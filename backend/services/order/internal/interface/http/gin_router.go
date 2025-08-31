package http

import (
	"order_service/internal/application/service"

	"github.com/gin-gonic/gin"
)

func NewRouter(orderService service.OrderService) *gin.Engine {
	r := gin.Default()

	r.Use(func(c *gin.Context) {
		c.Header("Access-Control-Allow-Origin", "*")
		c.Header("Access-Control-Allow-Methods", "GET, POST, PUT, DELETE, OPTIONS")
		c.Header("Access-Control-Allow-Headers", "Origin, Content-Type, Content-Length, Accept-Encoding, X-CSRF-Token, Authorization")

		if c.Request.Method == "OPTIONS" {
			c.AbortWithStatus(204)
			return
		}

		c.Next()
	})

	orderHandler := NewOrderHandler(orderService)
	r.GET("/orders/:id", orderHandler.GetOrder)

	return r
}
