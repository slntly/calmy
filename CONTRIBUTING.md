# Contributing to calmy ☕

Thank you for considering contributing to `calmy`! Whether you're a seasoned Gleam developer or learning the language for the first time, your ideas and Pull Requests are very welcome.

## Philosophy

`calmy` is designed to be **minimal, calm, and dependency-light**:
- Keep the default look clean, subtle, and free of visual clutter.
- New visual tweaks (like colors or custom symbols) should ideally be **opt-in** via `src/config.gleam` or CLI flags so the default experience stays cozy and monochrome.
- Avoid adding external runtime dependencies unless truly necessary.

## Development Setup

Make sure you have [Gleam](https://gleam.run) installed (along with Erlang/OTP or Bun/Node.js).

1. Fork and clone the repository:
   ```sh
   git clone https://github.com/slntly/calmy.git
   cd calmy
   ```

2. Run `calmy` locally:
   ```sh
   gleam run
   ```

3. Run the test suite:
   ```sh
   gleam test
   ```

## Before Submitting a Pull Request

Please make sure your code passes formatting and tests (these are also checked automatically by CI):

```sh
gleam format --check src test
gleam test
```

If you're unsure about a bigger feature or design change, feel free to open an Issue first to discuss it. Happy coding!
