# Test doubles

Use doubles only at system boundaries. Keep project-owned collaborators real.
Isolate databases and filesystems when practical. Substitute external services,
time or randomness through an interface specific to the operation.

For JavaScript and TypeScript HTTP clients, prefer [MSW](https://mswjs.io/)
at the request boundary. Cover relevant success, error, empty and boundary
responses. Assert the observable result or UI state.
