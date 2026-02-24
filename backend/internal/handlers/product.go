package handlers

import (
	"net/http"
	"product-api/internal/db"
	"product-api/internal/models"

	"github.com/gin-gonic/gin"
)

func GetProducts(c *gin.Context) {
	var products []models.Product
	err := db.Client.DB.From("product").Select("*").Execute(&products)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"status": "error", "message": err.Error()})
		return
	}

	c.JSON(http.StatusOK, gin.H{"status": "success", "data": products})
}

func CreateProduct(c *gin.Context) {
	var input models.Product
	if err := c.ShouldBindJSON(&input); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"status": "error", "message": err.Error()})
		return
	}

	var results []models.Product
	err := db.Client.DB.From("product").Insert(input).Execute(&results)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"status": "error", "message": err.Error()})
		return
	}

	if len(results) > 0 {
		c.JSON(http.StatusCreated, gin.H{"status": "success", "data": results[0]})
	} else {
		c.JSON(http.StatusCreated, gin.H{"status": "success", "data": input}) // Fallback if result empty
	}
}

func UpdateProduct(c *gin.Context) {
	id := c.Param("id")
	var input models.Product
	if err := c.ShouldBindJSON(&input); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"status": "error", "message": err.Error()})
		return
	}

	var results []models.Product
	err := db.Client.DB.From("product").Update(input).Eq("id", id).Execute(&results)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"status": "error", "message": err.Error()})
		return
	}

	if len(results) > 0 {
		c.JSON(http.StatusOK, gin.H{"status": "success", "data": results[0]})
	} else {
		c.JSON(http.StatusOK, gin.H{"status": "success", "message": "Product updated"})
	}
}

func DeleteProduct(c *gin.Context) {
	id := c.Param("id")

	var results []models.Product
	err := db.Client.DB.From("product").Delete().Eq("id", id).Execute(&results)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"status": "error", "message": err.Error()})
		return
	}

	c.JSON(http.StatusOK, gin.H{"status": "success", "message": "Product deleted"})
}
