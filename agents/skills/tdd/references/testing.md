# Test design

Follow the repository's testing guidance. Keep tests that fail when the
behaviour breaks and pass after an internal refactor.

- Use representative inputs and an independent expected result. Avoid
  reimplementing the production algorithm or asserting on the fixture itself.
- Check observable contracts such as outgoing payloads and error types callers
  handle. Avoid private methods, internal call counts or ordering, and incidental
  message wording.
- Extend an existing case table when possible. Skip tests that merely replay a
  trivial fix, guard a dependency's bug or check for a constant, string or
  configuration entry.
