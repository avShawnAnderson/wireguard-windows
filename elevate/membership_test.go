//go:build windows

package elevate

import (
	"testing"

	"golang.org/x/sys/windows"
)

func TestTokenIsElevatedOrElevatable(t *testing.T) {
	var token windows.Token
	err := windows.OpenProcessToken(windows.CurrentProcess(), windows.TOKEN_QUERY|windows.TOKEN_DUPLICATE, &token)
	if err != nil {
		t.Fatalf("OpenProcessToken: %v", err)
	}
	defer token.Close()

	got := TokenIsElevatedOrElevatable(token)

	if token.IsElevated() && !got {
		t.Fatalf("expected elevated token to be allowed")
	}

	if isAdmin(token) && !got {
		t.Fatalf("expected admin token to be allowed")
	}

	linked, err := token.GetLinkedToken()
	if err == nil {
		defer linked.Close()
		if linked.IsElevated() && !got {
			t.Fatalf("expected linked elevated token to be allowed")
		}
		if isAdmin(linked) && !got {
			t.Fatalf("expected linked admin token to be allowed")
		}
	}
}
