# Changelog

## 2026-12-18 - Sprint release (dev -> main)
<!-- changelog-release-pr: #2603 -->

### 🐛 Bug Fixes

- Fix search result counters so page 2 starts at 21 instead of 41 by @ebtoner in [#2557](https://github.com/cul-it/blacklight-cornell/pull/2557) ([DACCESS-1028](https://culibrary.atlassian.net/browse/DACCESS-1028)) (#2557)
- Fix Docker Scout vulnerabilities and pin json below 3.0 so the app starts in production by @JeremyDuncan in [#2568](https://github.com/cul-it/blacklight-cornell/pull/2568) ([DACCESS-932](https://culibrary.atlassian.net/browse/DACCESS-932), [DACCESS-1040](https://culibrary.atlassian.net/browse/DACCESS-1040)) (#2568)
- Resolve 500 error after successfully emailing records from the Book Bag by @ebtoner in [#2581](https://github.com/cul-it/blacklight-cornell/pull/2581) ([DACCESS-1070](https://culibrary.atlassian.net/browse/DACCESS-1070)) (#2581)
- Resolve failing email specs by choosing the login check per request by @JeremyDuncan in [#2588](https://github.com/cul-it/blacklight-cornell/pull/2588) ([DACCESS-1089](https://culibrary.atlassian.net/browse/DACCESS-1089)) (#2588)
- Fix empty list in online links and improve link and status styling in the Availability box by @mhk33 in [#2590](https://github.com/cul-it/blacklight-cornell/pull/2590) ([DACCESS-1086](https://culibrary.atlassian.net/browse/DACCESS-1086), [DACCESS-962](https://culibrary.atlassian.net/browse/DACCESS-962)) (#2590)
- Fix virtual shelf loading when opening items from Selected Items or Book Bag by @JeremyDuncan in [#2598](https://github.com/cul-it/blacklight-cornell/pull/2598) ([DACCESS-1041](https://culibrary.atlassian.net/browse/DACCESS-1041)) (#2598)
- Fix broken email button on the Selected Items page by @ebtoner in [#2599](https://github.com/cul-it/blacklight-cornell/pull/2599) ([DACCESS-1076](https://culibrary.atlassian.net/browse/DACCESS-1076)) (#2599)
- Fix virtual browse updating when a different call number is selected on item records by @ebtoner in [#2596](https://github.com/cul-it/blacklight-cornell/pull/2596) ([DACCESS-877](https://culibrary.atlassian.net/browse/DACCESS-877)) (#2596)
- Show Previous/Next links on item pages opened in a new tab from search results by @JeremyDuncan in [#2597](https://github.com/cul-it/blacklight-cornell/pull/2597) ([DACCESS-1094](https://culibrary.atlassian.net/browse/DACCESS-1094)) (#2597)
- Remove Cancel links and clean up email and bookmark modals by @ebtoner in [#2600](https://github.com/cul-it/blacklight-cornell/pull/2600) ([DACCESS-1078](https://culibrary.atlassian.net/browse/DACCESS-1078)) (#2600)
- Render the linked data acknowledgement only when data exists and fix bottom margins on browse info pages by @JeremyDuncan in [#2356](https://github.com/cul-it/blacklight-cornell/pull/2356) ([DACCESS-609](https://culibrary.atlassian.net/browse/DACCESS-609)) (#2356)
- Fix flaky tests by using saved responses for external services and stabilizing Selenium by @JeremyDuncan in [#2576](https://github.com/cul-it/blacklight-cornell/pull/2576) ([DACCESS-913](https://culibrary.atlassian.net/browse/DACCESS-913)) (#2576)
- Fix bug where suppressed records appear in call number browse [#93](https://github.com/cul-it/da-solr-availability/pull/93) ([DACCESS-1053](https://culibrary.atlassian.net/browse/DACCESS-1053))
- Don't build subject term json when term is empty string [#236](https://github.com/cul-it/da-solr/pull/236) ([DACCESS-904](https://culibrary.atlassian.net/browse/DACCESS-904))

### 🚀 Features

- Replace Source Sans Pro with the system font stack for better diacritics display and faster loading by @mhk33 in [#2558](https://github.com/cul-it/blacklight-cornell/pull/2558) ([DACCESS-1038](https://culibrary.atlassian.net/browse/DACCESS-1038)) (#2558)
- Adjust font sizes across the catalog for the system font change and soften home page wording by @mhk33 in [#2564](https://github.com/cul-it/blacklight-cornell/pull/2564) ([DACCESS-1038](https://culibrary.atlassian.net/browse/DACCESS-1038)) (#2564)
- Show a helpful contact-us message in the Availability box when a record has no holdings by @mhk33 in [#2574](https://github.com/cul-it/blacklight-cornell/pull/2574) ([DACCESS-1013](https://culibrary.atlassian.net/browse/DACCESS-1013)) (#2574)
- Add a Cornell-branded signature to record emails and clean up the email template and previews by @ebtoner in [#2569](https://github.com/cul-it/blacklight-cornell/pull/2569) ([DACCESS-844](https://culibrary.atlassian.net/browse/DACCESS-844)) (#2569)
- Clean up base styles with consistent highlight boxes and remove the unneeded top link by @mhk33 in [#2586](https://github.com/cul-it/blacklight-cornell/pull/2586) ([DACCESS-982](https://culibrary.atlassian.net/browse/DACCESS-982)) (#2586)
- Add language attributes to non-English record titles for screen readers by @ebtoner in [#2579](https://github.com/cul-it/blacklight-cornell/pull/2579) ([DACCESS-964](https://culibrary.atlassian.net/browse/DACCESS-964)) (#2579) [#92](https://github.com/cul-it/da-solr-availability/pull/92) [#237](https://github.com/cul-it/da-solr/pull/237) [#226](https://github.com/cul-it/da-solr/pull/226) ([DACCESS-964](https://culibrary.atlassian.net/browse/DACCESS-593)) (#593)
- Prevent duplicate ArchivesSpace links from appearing as Finding Aid links by @sarah-cul in [#2580](https://github.com/cul-it/blacklight-cornell/pull/2580) ([DACCESS-1013](https://culibrary.atlassian.net/browse/DACCESS-1013)) (#2580)
- Allow hiding Wikidata on specific Author-Title browse pages and catalog items by @JeremyDuncan in [#2602](https://github.com/cul-it/blacklight-cornell/pull/2602) ([DACCESS-23](https://culibrary.atlassian.net/browse/DACCESS-23)) (#2602)
- Don't show subject terms with no source vocabulary when LC subjects are also present [#241](https://github.com/cul-it/da-solr/pull/241) ([DACCESS-1069](https://culibrary.atlassian.net/browse/DACCESS-1069))
- Recognize "Willis Room" as a call number prefix [#93](https://github.com/cul-it/da-solr-availability/pull/93) ([DACCESS-1053](https://culibrary.atlassian.net/browse/DACCESS-1053))
- Add Olin Library > Games to location facet ([DACCESS-1048](https://culibrary.atlassian.net/browse/DACCESS-1048))
- Add LC authority identifiers to author, author-title, and subject indexes [#238](https://github.com/cul-it/da-solr/pull/238) ([DACCESS-1046](https://culibrary.atlassian.net/browse/DACCESS-1046))
- Add binding notes to display [#239](https://github.com/cul-it/da-solr/pull/239) ([DACCESS-1027](https://culibrary.atlassian.net/browse/DACCESS-1027))
- Add counts for open recall, page, and hold requests to indexed data [#94](https://github.com/cul-it/da-solr-availability/pull/94) ([DACCESS-155](https://culibrary.atlassian.net/browse/DACCESS-155))
- Apply more agressive subject display de-duplication [#236](https://github.com/cul-it/da-solr/pull/236) ([DACCESS-652](https://culibrary.atlassian.net/browse/DACCESS-652))
- Add video-game subject vocabulary terms (vgmsgg, vgmsng, olacvggt) to display [#236](https://github.com/cul-it/da-solr/pull/236) ([DACCESS-928](https://culibrary.atlassian.net/browse/DACCESS-928))

### 🧰 Maintenance

- Update bump of dependencies, rolling 15 Dependabot updates (Rails 8.1.4.1, nokogiri, omniauth and others) into one by @JeremyDuncan in [#2566](https://github.com/cul-it/blacklight-cornell/pull/2566) ([DACCESS-1040](https://culibrary.atlassian.net/browse/DACCESS-1040)) (#2566)
- Add git back to development images so git-sourced gems can be updated in dev containers by @JeremyDuncan in [#2573](https://github.com/cul-it/blacklight-cornell/pull/2573) (#2573)
- Remove unnecessary gems, upgrade sprockets to v4, dotenv and puma by @chrisrlc in [#2567](https://github.com/cul-it/blacklight-cornell/pull/2567) ([DACCESS-1020](https://culibrary.atlassian.net/browse/DACCESS-1020)) (#2567)
- Remove unused capybara-email gem by @chrisrlc in [#2578](https://github.com/cul-it/blacklight-cornell/pull/2578) ([DACCESS-1020](https://culibrary.atlassian.net/browse/DACCESS-1020)) (#2578)
- Address Ruby 3.4 frozen string literal warnings by @chrisrlc in [#2577](https://github.com/cul-it/blacklight-cornell/pull/2577) ([DACCESS-987](https://culibrary.atlassian.net/browse/DACCESS-987)) (#2577)
- Remove obsolete SerialsSolutions erm_data update functionality by @chrisrlc in [#2575](https://github.com/cul-it/blacklight-cornell/pull/2575) ([DACCESS-605](https://culibrary.atlassian.net/browse/DACCESS-605)) (#2575)
- Upgrade Ruby to 4.0.10 by @chrisrlc in [#2582](https://github.com/cul-it/blacklight-cornell/pull/2582) (#2582)
- Remove the unmaintained spreewald gem from Cucumber tests by @JeremyDuncan in [#2584](https://github.com/cul-it/blacklight-cornell/pull/2584) ([DACCESS-1073](https://culibrary.atlassian.net/browse/DACCESS-1073)) (#2584)
- Rewrite CoffeeScript in plain JavaScript and fix related tests by @chrisrlc in [#2587](https://github.com/cul-it/blacklight-cornell/pull/2587) ([DACCESS-966](https://culibrary.atlassian.net/browse/DACCESS-966)) (#2587)
- Point test environment to S3 and new test Solr indexes, and clean up unused Solr config by @chrisrlc in [#2591](https://github.com/cul-it/blacklight-cornell/pull/2591) ([DACCESS-697](https://culibrary.atlassian.net/browse/DACCESS-697)) (#2591)
- Resolve SimpleCov deprecation warnings in test output by @JeremyDuncan in [#2594](https://github.com/cul-it/blacklight-cornell/pull/2594) ([DACCESS-1091](https://culibrary.atlassian.net/browse/DACCESS-1091)) (#2594)
- Enable Rails strong parameters to prevent unpermitted mass assignment by @chrisrlc in [#2595](https://github.com/cul-it/blacklight-cornell/pull/2595) ([DACCESS-738](https://culibrary.atlassian.net/browse/DACCESS-738)) (#2595)
- Clean up stylesheets and remove old logos; fix email modal field widths by @mhk33 in [#2593](https://github.com/cul-it/blacklight-cornell/pull/2593) ([DACCESS-982](https://culibrary.atlassian.net/browse/DACCESS-982), [DACCESS-1100](https://culibrary.atlassian.net/browse/DACCESS-1100)) (#2593)
- Update blacklight_cornell_requests and my_account gem versions by @sarah-cul in [#2605](https://github.com/cul-it/blacklight-cornell/pull/2605) (#2605)
- Update changelog workflow to create one release-notes PR per sprint and skip Jenkins tests for changelog-only changes by @JeremyDuncan in [#2559](https://github.com/cul-it/blacklight-cornell/pull/2559) ([DACCESS-952](https://culibrary.atlassian.net/browse/DACCESS-952)) (#2559)
- Remove Captcha code and the custom email form view in favor of Blacklight defaults by @ebtoner in [#2583](https://github.com/cul-it/blacklight-cornell/pull/2583) ([DACCESS-1071](https://culibrary.atlassian.net/browse/DACCESS-1071)) (#2583)
- Remove unused VCR gem and share Solr retry logic with RSpec tests by @JeremyDuncan in [#2592](https://github.com/cul-it/blacklight-cornell/pull/2592) ([DACCESS-1090](https://culibrary.atlassian.net/browse/DACCESS-1090)) (#2592)
- Improve speed of nightly updates to author, author-title, subject browse data [#238](https://github.com/cul-it/da-solr/pull/238) ([DACCESS-1047](https://culibrary.atlassian.net/browse/DACCESS-1047))
- Restructure nightly export to POD for speed and stability ([DACCESS-1012](https://culibrary.atlassian.net/browse/DACCESS-1012))
- Restructure indexing code to introduce timeouts on all web, Folio, and database requests [#242](https://github.com/cul-it/da-solr/pull/242) [#95](https://github.com/cul-it/da-solr-availability/pull/95) ([DACCESS-1009](https://culibrary.atlassian.net/browse/DACCESS-1009))
- Restructure subject term vocabulary identification to ignore slashes and any following text [#236](https://github.com/cul-it/da-solr/pull/236) [#95](https://github.com/cul-it/da-solr-availability/pull/95) ([DACCESS-578](https://culibrary.atlassian.net/browse/DACCESS-578))

### 🦮 Accessibility

- Add a screen-reader label to the search logic info icon by @mhk33 in [#2589](https://github.com/cul-it/blacklight-cornell/pull/2589) ([DACCESS-1079](https://culibrary.atlassian.net/browse/DACCESS-1079)) (#2589)
- Refactor Aeon request views to use shared Rails assets and improve wording by @sarah-cul in [#2585](https://github.com/cul-it/blacklight-cornell/pull/2585) ([DACCESS-971](https://culibrary.atlassian.net/browse/DACCESS-971), [DACCESS-1056](https://culibrary.atlassian.net/browse/DACCESS-1056)) (#2585)

## 2026-11-19 - Sprint release (dev -> main)

### 🧰 Maintenance

- Update Ruby to 3.4.13 to apply a security patch for vulnerabilities in Regexp and String by @ebtoner in [#2552](https://github.com/cul-it/blacklight-cornell/pull/2552) (#2552)

## 2026-09-01 - Sprint release (dev -> main)

### 🐛 Bug Fixes

- Update My Account to the latest version, resolving several bugs in the renewals and cancellations flow by @Baroquem in [#2533](https://github.com/cul-it/blacklight-cornell/pull/2533) (#2533)

## 2026-09-01 - Sprint release (dev -> main)

### 🚀 Features

- Add AND prefix to advanced search constraint labels to clarify combined facet filters by @ebtoner in [#2521](https://github.com/cul-it/blacklight-cornell/pull/2521) ([DACCESS-638](https://culibrary.atlassian.net/browse/DACCESS-638)) (#2521)
- Hide request buttons on Digital CoLab item records and clean up duplicate button IDs by @Baroquem in [#2505](https://github.com/cul-it/blacklight-cornell/pull/2505) ([DACCESS-216](https://culibrary.atlassian.net/browse/DACCESS-216)) (#2505)
- Add fallback link and description fields so research guide bento results no longer appear broken by @ebtoner in [#2512](https://github.com/cul-it/blacklight-cornell/pull/2512) ([DACCESS-969](https://culibrary.atlassian.net/browse/DACCESS-969)) (#2512)

### 🐛 Bug Fixes

- Fix sign-in redirecting to a broken internal facet URL instead of back to your search results by @JeremyDuncan in [#2529](https://github.com/cul-it/blacklight-cornell/pull/2529) ([DACCESS-1000](https://culibrary.atlassian.net/browse/DACCESS-1000)) (#2529)
- Exclude non-public facets from search requests to reduce Solr response times by @ebtoner in [#2525](https://github.com/cul-it/blacklight-cornell/pull/2525) ([DACCESS-750](https://culibrary.atlassian.net/browse/DACCESS-750)) (#2525)
- Improve search results layout, facet spacing, and browse page styling for Bootstrap 5 by @mhk33 in [#2523](https://github.com/cul-it/blacklight-cornell/pull/2523) ([DACCESS-986](https://culibrary.atlassian.net/browse/DACCESS-986)) (#2523)
- Show the Request item button for Aspace records that also have circulating holdings by @sarah-cul in [#2517](https://github.com/cul-it/blacklight-cornell/pull/2517) ([DACCESS-961](https://culibrary.atlassian.net/browse/DACCESS-961)) (#2517)
- Fix spacing and icon placement issues in the location and call number hierarchy facets by @ebtoner in [#2524](https://github.com/cul-it/blacklight-cornell/pull/2524) ([DACCESS-968](https://culibrary.atlassian.net/browse/DACCESS-968)) (#2524)
- Upgrade blacklight-hierarchy to 6.9.0, removing its jQuery dependency and updating icon styling by @chrisrlc in [#2518](https://github.com/cul-it/blacklight-cornell/pull/2518) ([DACCESS-968](https://culibrary.atlassian.net/browse/DACCESS-968)) (#2518)
- Remove the Looking
for
more? sidebar from search results pages that return zero results by @chrisrlc in [#2519](https://github.com/cul-it/blacklight-cornell/pull/2519) ([DACCESS-983](https://culibrary.atlassian.net/browse/DACCESS-983)) (#2519)
- Fix the record Email feature that broke when no search_field is provided in a query by @chrisrlc in [#2516](https://github.com/cul-it/blacklight-cornell/pull/2516) ([DACCESS-978](https://culibrary.atlassian.net/browse/DACCESS-978)) (#2516)
- Restore the Apply button and fix error message placement in the publication year range facet by @chrisrlc in [#2515](https://github.com/cul-it/blacklight-cornell/pull/2515) ([DACCESS-975](https://culibrary.atlassian.net/browse/DACCESS-975)) (#2515)
- Update the My Account library to fix a login bug and add Bootstrap 5 support by @chrisrlc in [#2514](https://github.com/cul-it/blacklight-cornell/pull/2514) ([DACCESS-961](https://culibrary.atlassian.net/browse/DACCESS-961), [DACCESS-970](https://culibrary.atlassian.net/browse/DACCESS-970)) (#2514)
- Upgrade Blacklight to v8.12.3, fixing bookbag checkbox selections lost on page refresh by @chrisrlc in [#2507](https://github.com/cul-it/blacklight-cornell/pull/2507) ([DACCESS-739](https://culibrary.atlassian.net/browse/DACCESS-739), [DACCESS-942](https://culibrary.atlassian.net/browse/DACCESS-942)) (#2507)
- Make basic search queries consistently default to searching all fields when none is specified by @ebtoner in [#2502](https://github.com/cul-it/blacklight-cornell/pull/2502) ([DACCESS-917](https://culibrary.atlassian.net/browse/DACCESS-917)) (#2502)

### 🦮 Accessibility

- Remove unsupported aria-label attributes from div elements to resolve accessibility scan errors by @sarah-cul in [#2509](https://github.com/cul-it/blacklight-cornell/pull/2509) ([DACCESS-955](https://culibrary.atlassian.net/browse/DACCESS-955)) (#2509)

### 🧰 Maintenance

- Update Requests and My Account to their latest releases (5.6 and 2.6) by @Baroquem in [#2528](https://github.com/cul-it/blacklight-cornell/pull/2528) (#2528)
- Clean up footer, item tools, and bookbag debug styling for consistency with Bootstrap 5 by @mhk33 in [#2527](https://github.com/cul-it/blacklight-cornell/pull/2527) ([DACCESS-986](https://culibrary.atlassian.net/browse/DACCESS-986)) (#2527)
- Remove obsolete spinner libraries and legacy holdings/backend code no longer in use by @Baroquem in [#2526](https://github.com/cul-it/blacklight-cornell/pull/2526) ([DACCESS-977](https://culibrary.atlassian.net/browse/DACCESS-977), [DACCESS-988](https://culibrary.atlassian.net/browse/DACCESS-988)) (#2526)
- Update blacklight_cornell_requests to the latest development version by @chrisrlc in [#2522](https://github.com/cul-it/blacklight-cornell/pull/2522) (#2522)
- Improve print layout spacing and add dedicated print styles for Aeon request pages by @mhk33 in [#2520](https://github.com/cul-it/blacklight-cornell/pull/2520) ([DACCESS-984](https://culibrary.atlassian.net/browse/DACCESS-984)) (#2520)
- Upgrade Rails to 8.1 and update dependencies to resolve dependabot security alerts by @chrisrlc in [#2510](https://github.com/cul-it/blacklight-cornell/pull/2510) ([DACCESS-939](https://culibrary.atlassian.net/browse/DACCESS-939)) (#2510)
- Update Aeon request forms to Bootstrap 5 and fix excess page scrolling on holdings checkboxes by @sarah-cul in [#2513](https://github.com/cul-it/blacklight-cornell/pull/2513) ([DACCESS-918](https://culibrary.atlassian.net/browse/DACCESS-918)) (#2513)
- Upgrade Bootstrap from v4 to v5 and replace bootbox.js with native Bootstrap modals by @chrisrlc in [#2511](https://github.com/cul-it/blacklight-cornell/pull/2511) ([DACCESS-918](https://culibrary.atlassian.net/browse/DACCESS-918)) (#2511)
- Remove the survey button from bento search pages by @mhk33 in [#2508](https://github.com/cul-it/blacklight-cornell/pull/2508) ([DACCESS-959](https://culibrary.atlassian.net/browse/DACCESS-959)) (#2508)
- Update the LibGuides API integration to v1.2 with OAuth token caching and improved search relevance by @ebtoner in [#2506](https://github.com/cul-it/blacklight-cornell/pull/2506) ([DACCESS-940](https://culibrary.atlassian.net/browse/DACCESS-940)) (#2506)
- Enable eager loading of classes in production and integration environments to improve boot performance by @chrisrlc in [#2503](https://github.com/cul-it/blacklight-cornell/pull/2503) ([DACCESS-935](https://culibrary.atlassian.net/browse/DACCESS-935)) (#2503)
- Remove unused legacy Elastic Beanstalk configuration files by @chrisrlc in [#2504](https://github.com/cul-it/blacklight-cornell/pull/2504) (#2504)

## 2026-07-09 - Sprint release (dev -> main)

### 🚀 Features

- Make PUI ArchivesSpace finding aid link more visible as a button and remove duplicate finding aid links by @sarah-cul in [#2492](https://github.com/cul-it/blacklight-cornell/pull/2492) ([DACCESS-796](https://culibrary.atlassian.net/browse/DACCESS-796), [DACCESS-300](https://culibrary.atlassian.net/browse/DACCESS-300)) (#2492)

### 🧰 Maintenance

- Add data-location and data-call-number attributes to item holdings for ILLiad add-on integration by @Baroquem in [#2491](https://github.com/cul-it/blacklight-cornell/pull/2491) ([DACCESS-373](https://culibrary.atlassian.net/browse/DACCESS-373)) (#2491)
- Update gems and bump Ruby to 3.4.10 to address flagged security vulnerabilities by @chrisrlc in [#2493](https://github.com/cul-it/blacklight-cornell/pull/2493) ([DACCESS-930](https://culibrary.atlassian.net/browse/DACCESS-930)) (#2493)
- Update the culdafeedback listserv email after the change from Lyris to Simplelists by @mhk33 in [#2486](https://github.com/cul-it/blacklight-cornell/pull/2486) ([DACCESS-934](https://culibrary.atlassian.net/browse/DACCESS-934)) (#2486)
- Updated e-journal titles links to go directly to EBSCO rather than the redirected erms domain by @mhk33 in [#2487](https://github.com/cul-it/blacklight-cornell/pull/2487) ([DACCESS-933](https://culibrary.atlassian.net/browse/DACCESS-933)) (#2487)

## 2026-05-11 - Sprint release (dev -> main)

### 🚀 Features

- Update Requests and My Account gem versions to pull in latest changes and Rails 8 compatibility updates by @Baroquem in [#2479](https://github.com/cul-it/blacklight-cornell/pull/2479) ([DACCESS-849](https://culibrary.atlassian.net/browse/DACCESS-849), [DACCESS-651](https://culibrary.atlassian.net/browse/DACCESS-651), [DACCESS-741](https://culibrary.atlassian.net/browse/DACCESS-741), [DACCESS-740](https://culibrary.atlassian.net/browse/DACCESS-740), [DACCESS-29](https://culibrary.atlassian.net/browse/DACCESS-29), [DACCESS-15](https://culibrary.atlassian.net/browse/DACCESS-15)) (#2479)
- Add 'Title Begins With' search field to the browse view dropdown by @JeremyDuncan in [#2460](https://github.com/cul-it/blacklight-cornell/pull/2460) ([DACCESS-881](https://culibrary.atlassian.net/browse/DACCESS-881)) (#2460)
- Add automated changelog generation GitHub Actions workflow supporting draft artifacts and CHANGELOG.md updates by @JeremyDuncan in [#2458](https://github.com/cul-it/blacklight-cornell/pull/2458) ([DACCESS-907](https://culibrary.atlassian.net/browse/DACCESS-907)) (#2458)
- Add pull request template to standardize PR descriptions with sections for description, related issues, type of change, testing instructions, screenshots, and deployment notes by @JeremyDuncan in [#2455](https://github.com/cul-it/blacklight-cornell/pull/2455) (#2455)

### 🐛 Bug Fixes

- Fix 'View all Catalog results' bento search link to include search_field=all_fields and refactor results link URL encoding by @ebtoner in [#2476](https://github.com/cul-it/blacklight-cornell/pull/2476) ([DACCESS-916](https://culibrary.atlassian.net/browse/DACCESS-916)) (#2476)
- Fix changelog automation workflow to use PR-based tracking and resolve workflow concurrency issue that caused runs to cancel each other by @JeremyDuncan in [#2473](https://github.com/cul-it/blacklight-cornell/pull/2473) ([DACCESS-907](https://culibrary.atlassian.net/browse/DACCESS-907)) (#2473)
- Fix asynchronous loading of call number facets when forward slashes are present by moving query sanitization for slashes, backslashes, and double-encoded spaces into SearchBuilder by @ebtoner in [#2472](https://github.com/cul-it/blacklight-cornell/pull/2472) ([DACCESS-882](https://culibrary.atlassian.net/browse/DACCESS-882)) (#2472)
- Fix changelog workflow to read AI release-note instructions from the current branch instead of main by @JeremyDuncan in [#2466](https://github.com/cul-it/blacklight-cornell/pull/2466) (#2466)
- Fix Devise Warden errors in controller specs by including Devise::Test::ControllerHelpers in the Rails helper, restoring expected controller-spec behavior after bookbag state initialization by @JeremyDuncan in [#2465](https://github.com/cul-it/blacklight-cornell/pull/2465) ([DACCESS-840](https://culibrary.atlassian.net/browse/DACCESS-840)) (#2465)
- Fix broken browser back button in bento search by removing legacy anchor scroll JavaScript by @mhk33 in [#2463](https://github.com/cul-it/blacklight-cornell/pull/2463) ([DACCESS-868](https://culibrary.atlassian.net/browse/DACCESS-868)) (#2463)
- Fix Book Bag count not displaying until the user visits the bookbag view by initializing bookbag state on page load by @JeremyDuncan in [#2462](https://github.com/cul-it/blacklight-cornell/pull/2462) ([DACCESS-840](https://culibrary.atlassian.net/browse/DACCESS-840)) (#2462)

### 🦮 Accessibility

- Fix multiple accessibility issues including empty container elements on item record page, missing list roles on special request forms, email label mismatch, header order, and keyboard accessibility for disabled checkboxes by @sarah-cul in [#2467](https://github.com/cul-it/blacklight-cornell/pull/2467) ([DACCESS-896](https://culibrary.atlassian.net/browse/DACCESS-896), [DACCESS-895](https://culibrary.atlassian.net/browse/DACCESS-895), [DACCESS-908](https://culibrary.atlassian.net/browse/DACCESS-908), [DACCESS-898](https://culibrary.atlassian.net/browse/DACCESS-898), [DACCESS-915](https://culibrary.atlassian.net/browse/DACCESS-915)) (#2467)
- Fix selected items list role attribute to update dynamically when items are removed or form is reset by @sarah-cul in [#2475](https://github.com/cul-it/blacklight-cornell/pull/2475) ([DACCESS-895](https://culibrary.atlassian.net/browse/DACCESS-895)) (#2475)
- Fix aria-hidden typo in availability box TOU link icon, resolve SiteImprove italic-in-paragraph error for databases, and replace improper H3 headings with divs for subtitle and author in item view by @mhk33 in [#2456](https://github.com/cul-it/blacklight-cornell/pull/2456) ([DACCESS-899](https://culibrary.atlassian.net/browse/DACCESS-899)) (#2456)
- Change fixed font sizes to relative units in Databases, Digital Collections, Terms of Use, and Footer sections to address SiteImprove AAA accessibility error by @mhk33 in [#2459](https://github.com/cul-it/blacklight-cornell/pull/2459) ([DACCESS-894](https://culibrary.atlassian.net/browse/DACCESS-894)) (#2459)

### 🧰 Maintenance

- Upgrade application to Rails 8, update blacklight-hierarchy gem, bump dependencies, add custom error pages for 422 and 400 responses, and patch Docker Scout vulnerability by @chrisrlc in [#2453](https://github.com/cul-it/blacklight-cornell/pull/2453) ([DACCESS-856](https://culibrary.atlassian.net/browse/DACCESS-856), [DACCESS-887](https://culibrary.atlassian.net/browse/DACCESS-887)) (#2453)
- Bump devise from 5.0.3 to 5.0.4, fixing a security vulnerability (CVE-2026-40295) for open redirect via unvalidated Referer header on session timeout by @dependabot[bot] in [#2478](https://github.com/cul-it/blacklight-cornell/pull/2478) (#2478)
- Update Chromium version, unpin Chromium dependencies, add set -e for early test build error detection, and enable --no-cache flag in Jenkins test builds by @JeremyDuncan in [#2477](https://github.com/cul-it/blacklight-cornell/pull/2477) (#2477)
- Improve changelog workflow to enforce fixed section ordering, newest-to-oldest PR ordering, Created date output, clickable PR links, and PR-based changelog update flow by @JeremyDuncan in [#2468](https://github.com/cul-it/blacklight-cornell/pull/2468) ([DACCESS-907](https://culibrary.atlassian.net/browse/DACCESS-907)) (#2468)
- Replace deprecated document_show_fields and render_document_show_field_label with Blacklight's DocumentMetadataComponent in catalog record views by @chrisrlc in [#2461](https://github.com/cul-it/blacklight-cornell/pull/2461) ([DACCESS-824](https://culibrary.atlassian.net/browse/DACCESS-824), [DACCESS-825](https://culibrary.atlassian.net/browse/DACCESS-825)) (#2461)
- Fix flaky Cucumber javascript_loaded test scenarios by ensuring page paths are always root-relative URLs to prevent state-dependent navigation failures by @JeremyDuncan in [#2457](https://github.com/cul-it/blacklight-cornell/pull/2457) ([DACCESS-644](https://culibrary.atlassian.net/browse/DACCESS-644)) (#2457)
- Fix Jenkins CI pipeline and Docker test image to run containers as the Jenkins user so coverage output files have correct permissions and workspace cleanup succeeds by @JeremyDuncan in [#2438](https://github.com/cul-it/blacklight-cornell/pull/2438) ([DACCESS-737](https://culibrary.atlassian.net/browse/DACCESS-737)) (#2438)
- Resolve Blacklight 8 deprecation warnings for query_has_constraints? and filter_params by adopting has_constraints? and filters, and add a safelist of non-public facets to the catalog controller by @ebtoner in [#2401](https://github.com/cul-it/blacklight-cornell/pull/2401) ([DACCESS-750](https://culibrary.atlassian.net/browse/DACCESS-750), [DACCESS-755](https://culibrary.atlassian.net/browse/DACCESS-755)) (#2401)

# ChangelogSS-7627-b - update to ruby 3.1.2

DISCOVERYACCESS-7446-b - blacklight-cornell-merge-pr job has this line in it:
FOLIO_FEW='http://folio-opac-dev.library.cornell.edu:8983/solr/b2'
Changed that to b3

DISCOVERYACCESS-7194c - useless change to allow retesting

DISCOVERYACCESS-7454-c

## [dev-folio] - 2021-10-01

## [DISCOVERYACCESS-6995] - 2021-03-15
### Changed
DISCOVERYACCESS-6995 - change .env file settings: set SYNDETICS_UNBOUND_ENABLED=1 to turn on Syndetics Table of Contents feature
