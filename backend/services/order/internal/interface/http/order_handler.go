package http

import (
	"errors"
	"net/http"

	"order_service/internal/application/service"
	prjerror "order_service/internal/error"

	"github.com/gin-gonic/gin"
)

type OrderHandler struct {
	orderService service.OrderService
}

func NewOrderHandler(orderService service.OrderService) *OrderHandler {
	return &OrderHandler{orderService: orderService}
}

func (h *OrderHandler) GetOrder(c *gin.Context) {
	uid := c.Param("id")
	order, err := h.orderService.GetOrder(c.Request.Context(), uid)
	if errors.Is(err, prjerror.ErrOrderNotFound) {
		c.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "order not found"})
		return
	} else if err != nil {
		c.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "internal server error"})
		return
	}

	c.JSON(http.StatusOK, order)
}
