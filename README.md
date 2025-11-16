# Bash Unit Test Mocking and Spying Framework

This CLI tool helps to mock tests that call various third-party CLI tools. It simply confirms that those scripts would be called with the expected arguments.

This helps test the logic in your programs without having to rely on the third parties. 

## Usage

### Create a mocked alias of a CLI command

```bash
$ . mock-cli [CMD_TO_MOCK_OR_SPY] [EXPECTED_ARGUMENTS|[...]]
```

The `CMD_TO_MOCK_OR_SPY` is the name of the CLI tool, and `EXPECTED_ARGUMENTS` is all of the arguments, in exact order, that is expected to be passed to the CLI tool.

NOTE: Don't forget the '.' dot at the beginning, before the mock-cli command

### Show all existing mocked commands

This will show all of the existing mocked commands:

```bash
$ . mock-cli --show
```

### Unload mocked commands and restore default functionality

This unloads all of the mocked alias commands and restores the default functionality of the mocked tools.

```bash
$ . mock-cli --unload
```

### Reload mocked commands

If mocks have been unloaded, or the shell/terminal restarted, the existing mocked commands can be reloaded:

```bash
$ . mock-cli --reload
```

## Example

Let's say we have a script that calls gcloud to deploy an application to Google Cloud Platform. We want to test the logic to ensure that, if all tests pass and we're clear to deploy, that the gcloud command will be passed all of the expected arguments.

In our simple example, let's assume we don't want to migrate traffic to the new version, so we need `--no-promote` to be passed to gcloud. We also have a specific yaml file we want to use as the descriptor file, prod-app-yaml. Since version 1.0.9 is the latest, we're expecting to deploy 1.0.10. 

So in our test environment, we'll create a mock of the gcloud CLI tool as follows:

```bash
$ . mock-cli gcloud app deploy prod-app.yaml --no-promote --version 1.0.10
```

This then generates: `$HOME/.mock-bin-dir/gcloud__mock.sh` and creates an alias for it. So when we run `gcloud` in our test environment, we can confirm that all of the logic in our program is correct and that gcloud would be called with the expected arguments:

```bash
$ gcloud app deploy prod-app.yaml --no-promote --version 1.0.10
gcloud run with expected input values
Step Passes
```

If something went wrong. For instance, let's say there was a problem with the function that computes the next version number, our unit test would fail. Here's an example where the version number incorrectly gets computed as 1.2 instead of 1.0.10:

```bash
$ gcloud app deploy prod-app.yaml --no-promote --version 1.2
Error: gcloud run with different values than expected
  Expected: app deploy prod-app.yaml --no-promote --version 1.0.10
    Actual: app deploy prod-app.yaml --no-promote --version 1.2
Step Failed!
```

## Use Cases

One possible use case for this tool is to unit test GitHub Action workflows. By mocking the CLI commands, it's easier to check the logical flow of the CI/CD pipeline without having to actually do real deployments.

Oftentimes, we can tell whether or not we'll get the behavior we're expecting simply by looking at the generated commands and the arguments passed to them. 

Another use case is to test CLI tools which depend on other services. For instance, if I have a tool that uses qemu to launch VM's, I may mock qemu in order to unit test the VM launcher tool. All I need to know is this: Will qemu get called with the correct arguments based on the ones I pass into the VM launcher.

## Uninstall and/or removal

To remove the mocks and restore default CLI behavior, run:

```bash
$ . mock-cli --unload
```

And when testing again, to reload the mocks, run:

```bash
$ . mock-cli --reload
```

To completely remove the tool from the system, simply remove the `$HOME/.mock-bin-dir` directory where all of the mocked scripts are stored. If you've supplied your own `MOCK_BIN_DIR`, then remove that directory.

If you forgot to run `. mock-cli --unload` then simply reloading the shell or terminal will restore default behavior.

## Executing the tests of this tool

There are a few tests in the tests folder. The tests create a few mocks, using MOCK_BIN_DIR to isolate them to a test directory and then delete them afterwards. To execute the tests, run the script as follows:

```bash
$ cd tests
$ . ./tests.sh
```

NOTE: Don't forget the '.' dot at the beginning, before the mock-cli command

## License

Copyright (c) James Mortensen, 2023, 2025 MIT License

