# RobotFramework_MobileAutomation_Project

[![Robot dry run](https://github.com/momagdinayel/RobotFramework_MobileAutomation_Project/actions/workflows/tests.yml/badge.svg)](https://github.com/momagdinayel/RobotFramework_MobileAutomation_Project/actions/workflows/tests.yml)
![Robot Framework](https://img.shields.io/badge/Robot%20Framework-7.5-00C0B5?logo=robotframework&logoColor=white)
![AppiumLibrary](https://img.shields.io/badge/AppiumLibrary-3.2-7B1FA2)
![Appium](https://img.shields.io/badge/Appium-2%2B-662D91?logo=appium&logoColor=white)
![Platform](https://img.shields.io/badge/Android-UiAutomator2-3DDC84?logo=android&logoColor=white)

Robot Framework + AppiumLibrary mobile tests for the pre-production Android build of a ride-hailing rider app. The suites log in through the country/phone flow and then exercise the **Voucher** and **Offers** screens of the profile menu.

The tests drive a real app, so they need an Android device or emulator, an Appium server and the app installed. They cannot run on a plain CI machine; CI runs a syntax and keyword **dry run** instead (see [Run it](#run-it)).

## What it covers

| Suite | Test | Checks |
|-------|------|--------|
| `test/voucher.robot` | Open Application | Opens an Appium session against the emulator |
| `test/voucher.robot` | Open Application Valid Voucher Interact | Login, open Voucher, enter a promo code, an error/message element appears |
| `test/voucher.robot` | Open Application Invalid Voucher Interact | Same flow starting from the profile icon |
| `test/voucher.robot` | Verify Back Button in Voucher Screen | Back from Voucher returns to the profile screen (personal information, initials and phone are shown) |
| `test/food&marcket.robot` | Open Application offer Interact | Login, open Offers, the "Offers and promotions" title is shown |

## Tech stack

- **Robot Framework 7.5** and **AppiumLibrary 3.2** (Appium-Python-Client 6)
- **Appium 2+** server with the **UiAutomator2** driver
- Capabilities use the Appium 2 `appium:` vendor prefix and the server URL has no `/wd/hub`
- Robocop (errors only) and `robot --dryrun` in GitHub Actions

## Project structure

```
.
├── config
│   └── base.robot            # shared variables, locators, Open The Application / Login to App keywords
├── test
│   ├── voucher.resource      # keywords used by the voucher and offers suites
│   ├── voucher.robot         # voucher test cases
│   └── food&marcket.robot    # offers test case
├── requirements.txt          # pinned Python dependencies
└── .github/workflows/tests.yml
```

## Run it

### Dry run (no device needed)

Checks syntax, imports and that every keyword exists. This is what CI runs.

```bash
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
robot --dryrun --output NONE --report NONE --log NONE test
```

### Full run (needs a device and Appium)

1. Install Node.js, the Android SDK and start an emulator or connect a device (`adb devices` must list it).
2. Install and start Appium 2 with the Android driver:
   ```bash
   npm install -g appium
   appium driver install uiautomator2
   appium            # listens on http://127.0.0.1:4723
   ```
3. Install the pre-production APK on the device. The APK is not part of this repository and `*.apk` / `apps/` are git-ignored.
4. Adjust the connection variables in [`config/base.robot`](config/base.robot) or override them on the command line, then run:
   ```bash
   robot -d results \
     -v DEVICE_NAME:emulator-5554 \
     -v remote_url:http://127.0.0.1:4723 \
     test
   # only the smoke-tagged tests
   robot -d results -i smoke test
   ```

## Reports

Robot writes `log.html`, `report.html` and `output.xml` to the output directory (`results/` above). They are git-ignored.

## Notes

- Test data (a phone number in `Login to App`, `config/base.robot` line 25, and the `${promoCode}` variable, line 40) is hard-coded. Confirm these are non-production values before running the suites against a real account.
- `${app_path}` points to `apps/app-preproduction-google-debug.apk`, which you must provide yourself. It is only used by the `&{desired_capabilities}` dictionary; the tests start the already-installed app by package and activity.
- The locators belong to one specific pre-production build. A newer app build may need updated locators, so the full run has not been re-verified in 2026.
- `Open Application offer Interact` ends with a locator that looks unfinished (`////android.widget.TextView[@text="offer"]`). It is kept as written.

## Changelog

- **2026-12**: modernized for Robot Framework 7.5 and AppiumLibrary 3.2. Capabilities now use the `appium:` prefix, `automationName` is `UiAutomator2`, the desired-capabilities dictionary is a proper `&{}` variable, and the voucher keywords moved from `test/voucher.robot` into `test/voucher.resource` (a suite with test cases is not a valid resource). Resolved the README merge conflict, stopped committing Robot output and IDE files, pinned `requirements.txt` and added a GitHub Actions dry run.
- **2024-04**: merge conflict in `README.md` resolved (commit `28a1136`).
- **2024-02**: first version.
