---
name: export-delivery-spec
description: Export and delivery spec per platform.
category: video-editing
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user needs export settings or a delivery package for a finished video.

Inputs to collect: the platforms (LinkedIn, Facebook, Instagram, YouTube, client delivery), the source resolution and frame rate, and the file size limits.

Process:
1. Per platform: aspect ratio, resolution, frame rate, codec and maximum duration and size. State the date these specs were checked and the official page they came from.
2. Keep the project's frame rate; do not convert unless the platform requires it.
3. List the files to deliver: master, per-platform versions, subtitles file, thumbnail.
4. Add a file naming rule: project_platform_version_date.

Output: a spec table per platform, the delivery file list and the naming rule.

Boundaries: platform limits change. Never state them from memory as current - verify on the platform's official help page and cite it, or mark "to verify".

Before presenting, check: every limit has a source and a check date, and the file list covers every platform asked for.

Example - one 16:9 master and one 9:16 version for two platforms, with an SRT file and a JPG thumbnail, named brand_linkedin_v2_2026-11-03.
