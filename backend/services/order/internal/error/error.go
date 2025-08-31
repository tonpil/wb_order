package error

import "errors"

var (
	ErrOrderAlreadyExists = errors.New("order already exists")
	ErrOrderNotFound      = errors.New("order not found")
	ErrInvalidArgument    = errors.New("invalid argument")
)
