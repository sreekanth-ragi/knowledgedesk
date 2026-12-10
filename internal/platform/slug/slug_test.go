package slug

import (
	"testing"
)

func TestSafeURL(t *testing.T) {
	tests := []struct {
		name     string
		input    string
		expected string
	}{
		{
			name:     "No underscores",
			input:    "Hello World! This is a test_url",
			expected: "hello-world-this-is-a-test-url",
		},
		{
			name:     "No special characters!",
			input:    "Another Example: Testing 123!",
			expected: "another-example-testing-123",
		},
	}

	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			result := slugURL(tc.input)
			if result != tc.expected {
				t.Errorf("expected %q, got %q", tc.expected, result)
			}
		})
	}
}
