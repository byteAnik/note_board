# AI prompts

Tool: Claude Code (Claude Opus 5.5). Prompts are copied as typed, in order.

## 1. API integration

> pdf file requriment anujaye api integration koro model json to dart koro model modhe rakho
>
> repo file aie vabe rakhba then controller modhe call korba

Attached: the assessment brief (PDF) and an example repository class showing the `try` / `ApiResponse.withSuccess` / `ApiResponse.withError` pattern to follow.

Result: notice model, repository, mock API, controller, loading skeleton and controller tests.

## 2. Finish the integration

> complete koro

Result: the app was run and checked in Chrome, and the old analyzer warnings were fixed.

## 3. Localization and dark mode

The assistant had suggested localization and dark mode as the next step.

> yes koro

Result: English and Bangla translations, light and dark themes, and the ⋮ menu.

## 4. Remaining requirements

> baki gula add kore complete koro
> r model ta json to dart hobe fromjson to json format a

Result: handwritten `fromJson` / `toJson`, Riverpod codegen, go_router, the data / domain / presentation folders, README, screenshots and commits.

## 5. Analyzer error

> The getter 'token' isn't defined for the type 'AppConstants'.
> Try importing the library that defines 'token', correcting the name to the name of an existing getter, or defining a getter or field named 'token'.

Result: the `token` storage key, removed by hand along with unused constants, was restored.

## 6. Clean-up

The assistant had suggested removing unused code and packages left over from another project.

> ok koro

Result: 14 unused files and 10 unused packages removed.
