package main

import (
	"net/http"
	"github.com/strata-io/service-extension/orchestrator"
)

func IsAuthenticated(api orchestrator.Orchestrator, _ http.ResponseWriter, req *http.Request) bool {
	api.Logger().Info("msg", "Checking if user is authenticated", "req_url", req.URL.String())
	return true
}

func Authenticate(api orchestrator.Orchestrator, rw http.ResponseWriter, req *http.Request) {
	api.Logger().Info("msg", "Authenticating user", "req_url", req.URL.String())
	// NO OP
}