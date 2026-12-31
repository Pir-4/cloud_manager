"""Placeholder that keeps the test gate running: replace with real tests."""

from importlib.metadata import version

import cloud_manager


def test_package_is_installed() -> None:
    assert cloud_manager.__doc__
    assert version("cloud-manager")
