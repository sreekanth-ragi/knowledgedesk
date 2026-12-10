package slug

import (
	"fmt"
	"regexp"
	"strings"
)

func slugURL(url string) string {
	// Convert to lowercase
	slug := strings.ToLower(url)

	// Replace spaces and underscores with hyphens
	slug = strings.ReplaceAll(slug, " ", "-")
	slug = strings.ReplaceAll(slug, "_", "-")

	// Remove all non-alphanumeric characters except hyphens
	re := regexp.MustCompile(`[^a-z0-9-]`)
	slug = re.ReplaceAllString(slug, "")
	return slug
}
func main() {
	fmt.Println(slugURL("Hello World! This is a test_url."))
	fmt.Println(slugURL("Another Example: Testing 123!"))

}
