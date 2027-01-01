"""Run the scheme on a new, disposable simulator; never reset an existing device."""
import argparse
import json
import os
from pathlib import Path
import shutil
import signal
import subprocess
import sys


def simctl(*args, **kwargs):
    return subprocess.run(['xcrun', 'simctl', *args], text=True, **kwargs)


def choose(family):
    runtime_id = os.getenv('IOS_RUNTIME')
    device_id = os.getenv(family.upper() + '_TYPE')
    runtimes = json.loads(simctl('list', 'runtimes', '-j', check=True, stdout=subprocess.PIPE).stdout)['runtimes']
    available = []
    for runtime in runtimes:
        if not runtime['isAvailable'] or not runtime['identifier'].startswith('com.apple.CoreSimulator.SimRuntime.iOS-'):
            continue
        version = tuple(map(int, runtime['version'].split('.')))
        if version[0] >= 17 and (not runtime_id or runtime['identifier'] == runtime_id):
            available.append((version, runtime['identifier'], runtime))
    for _, identifier, runtime in sorted(available, reverse=True):
        models = [model for model in runtime['supportedDeviceTypes']
                  if model['name'].lower().startswith(family) and (not device_id or model['identifier'] == device_id)]
        if models:
            preferred = 'iPhone 17e' if family == 'iphone' else 'iPad Pro 11-inch (M5)'
            model = next((model for model in models if model['name'] == preferred), models[0])
            print(f"Testing {model['name']} on {runtime['name']}", flush=True)
            return model['identifier'], identifier
    sys.exit(f'No compatible {family} simulator. Check IOS_RUNTIME / device type or install iOS 17+ with make runtime.')


def test(family):
    device_type, runtime = choose(family)
    udid = simctl('create', 'IsaDraw QA ' + family, device_type, runtime,
                  check=True, stdout=subprocess.PIPE).stdout.strip()
    try:
        simctl('bootstatus', udid, '-b', check=True)
        simctl('status_bar', udid, 'override', '--time', '09:41', '--batteryState', 'charged',
               '--batteryLevel', '100', '--wifiBars', '3', check=True)
        result = Path('build') / (family + '.xcresult')
        if result.exists():
            shutil.rmtree(result)
        subprocess.run(['xcodebuild', '-quiet', '-project', 'IsaDraw.xcodeproj', '-scheme', 'IsaDraw',
                        '-derivedDataPath', 'build/' + family, '-destination', 'platform=iOS Simulator,id=' + udid,
                        '-parallel-testing-enabled', 'NO', '-resultBundlePath', str(result), 'test'], check=True)
        print(f'Passed: {result}', flush=True)
    finally:
        simctl('shutdown', udid, check=False)
        simctl('delete', udid, check=True)


if __name__ == '__main__':
    # Make/CI cancellation must run the same finally block as a failed test.
    signal.signal(signal.SIGTERM, lambda signum, _: sys.exit(128 + signum))
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('family', choices=['iphone', 'ipad'])
    try:
        test(parser.parse_args().family)
    except subprocess.CalledProcessError as error:
        sys.exit(str(error))
