package main

import (
	"log"
	"net/http"
	"product-api/internal/config"
	"product-api/internal/db"
	"product-api/internal/handlers"

	"github.com/gin-gonic/gin"
)

func main() {
	// Load Configuration
	cfg := config.LoadConfig()

	// Initialize Database
	db.Init(cfg.SupabaseURL, cfg.SupabaseKey)

	// Initialize Router
	r := gin.Default()

	// Routes
	r.GET("/product", handlers.GetProducts)
	r.POST("/product", handlers.CreateProduct)
	r.PUT("/product/:id", handlers.UpdateProduct)
	r.DELETE("/product/:id", handlers.DeleteProduct)

	// Health check
	r.GET("/", func(c *gin.Context) {
		c.JSON(http.StatusOK, gin.H{"message": "Product API is running"})
	})

	// Run Server
	log.Println("Server running on port 8080")
	if err := r.Run(":8080"); err != nil {
		log.Fatal("Failed to run server: ", err)
	}
}
