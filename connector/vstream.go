package connector

import (
	"context"
	"crypto/tls"
	"encoding/base64"
	"log"

	psdb "psdb-cdc/psdb/v1alpha1"

	"google.golang.org/grpc"
	"google.golang.org/grpc/credentials"
	"google.golang.org/grpc/metadata"

	"psdb-cdc/config"
)

func Connect(cfg config.Config, vgtid string) psdb.Connect_SyncClient {

	creds := credentials.NewTLS(&tls.Config{})

	conn, err := grpc.Dial(cfg.Host+":443",
		grpc.WithTransportCredentials(creds),
	)
	if err != nil {
		log.Fatal(err)
	}

	client := psdb.NewConnectClient(conn)

	auth := base64.StdEncoding.EncodeToString(
		[]byte(cfg.User + ":" + cfg.Password),
	)

	ctx := metadata.AppendToOutgoingContext(
		context.Background(),
		"authorization", "Basic "+auth,
	)

	req := &psdb.SyncRequest{
		Keyspace:  cfg.Database,
		TableName: cfg.Tables,
		Vgtid:     vgtid,
	}

	stream, err := client.Sync(ctx, req)
	if err != nil {
		log.Fatal(err)
	}

	return stream
}
