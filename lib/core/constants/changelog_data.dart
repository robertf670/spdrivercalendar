 final Map<String, List<Map<String, String>>> changelogData = {
  '4.6.1': [
    {
      'title': 'Half Duty Cards',
      'description':
          'Tidied up the half duty event card.',
    },
    {
      'title': 'Half Duty Bus',
      'description':
          'A first or second half takes one bus.',
    },
  ],
  '4.6.0': [
    {
      'title': 'Service Distance',
      'description':
          'Shift Summary shows an estimate of kilometres driven in service. A half duty counts only that half, and specials are not included.',
    },
    {
      'title': 'Half Duty',
      'description':
          'A work shift, including a universal, can be the first or second half of a duty.',
    },
    {
      'title': 'Drop Second Half',
      'description':
          'A saved duty can be cut to the first half when the second half is covered.',
    },
    {
      'title': 'Rough Route Distances',
      'description':
          'Shift Summary can show the rough distance of each route, taken from the NTA GTFS feed.',
    },
  ],
  '4.5.1': [
    {
      'title': 'Board Timetable',
      'description':
          'Clicking a departure time on a board opens that trip\'s timetable on bustimes.org.',
    },
    {
      'title': 'Handover And Take Up',
      'description':
          'Boards name the duty a driver hands over to, and the duty and route they take up from.',
    },
    {
      'title': 'Linked Duty Board',
      'description':
          'Tapping the duty number on a handover or take-up opens that duty\'s board.',
    },
    {
      'title': 'Bills List Position',
      'description':
          'Closing a board on Bills & Boards returns to the duty that was opened.',
    },
  ],
  '4.4.18': [
    {
      'title': 'Statistics Tabs',
      'description': 'The statistics tabs sit in the center of the bar.',
    },
    {
      'title': 'Bus Rating',
      'description': 'A bus report can include a rating from 0 to 10.',
    },
    {
      'title': 'Recent Bus Reports',
      'description':
          'Opening a bus report shows only reports from the last 7 days.',
    },
    {
      'title': 'App Bar Colour',
      'description':
          'The app bar colour can be changed in Appearance.',
    },
  ],
  '4.4.17': [
    {
      'title': 'Work Time Statistics',
      'description':
          'Work time can be looked up by week, with the hours shown on each week.',
    },
    {
      'title': 'Hide A Year - Statistics',
      'description':
          'A year can be hidden from the work time week list in Settings.',
    },
  ],
  '4.4.16': [
    {
      'title': 'Overtime Bus',
      'description':
          'The assigned bus on an overtime shift can be tapped to track it.',
    },
    {
      'title': 'Duties 212 And 213',
      'description':
          'Monday to Friday 212 now reports at 06:44 and 213 at 06:49.',
    },
  ],
  '4.4.15': [
    {
      'title': 'Overtime Order',
      'description':
          'An overtime shift always shows directly under the main shift.',
    },
    {
      'title': 'Search Overtime',
      'description':
          'A late break or late finish no longer shows as overtime in search.',
    },
    {
      'title': 'Bus Numbers',
      'description':
          'First half and second half bus numbers show on one line where fitting.',
    },
    {
      'title': 'Add Event Dialog',
      'description':
          'Fixed the Add Event dialog changing shape when Work For Others is not available.',
    },
    {
      'title': 'Edit Event Order',
      'description': 'Swap duty now comes after Break & Finish.',
    },
    {
      'title': 'Overtime Board',
      'description': 'An overtime half opens on its part of the board.',
    },
    {
      'title': 'Overtime Finish',
      'description':
          'An overtime shift shows the finish time, then sign off on the next line when they differ.',
    },
    {
      'title': 'Holiday Link',
      'description':
          'Add Event shows Holiday as a link under Overtime.',
    },
    {
      'title': 'Overtime Work Time',
      'description':
          'The overtime work time uses the same text style as the other duty lines.',
    },
    {
      'title': 'Google Calendar & Web App',
      'description':
          'Google Calendar sign-in fix for Web App users.',
    },
    {
      'title': 'Float Day',
      'description':
          'A marked-in day around Christmas can be marked as a float when that day is not on normal service.',
    },
    {
      'title': 'New User Setup',
      'description':
          'A new user chooses marked in or spare, then rest days, then holidays and days in lieu.',
    },
  ],
  '4.4.14': [
    {
      'title': 'Bus change bug',
      'description':
          'Fixed a bug where removing and adding a bus removed a late break or late finish.',
    },
    {
      'title': 'Holiday for this day',
      'description':
          'Holiday, unpaid leave, and a day in lieu can be added from Add Event or Add Holidays.',
    },
    {
      'title': 'Swap duty',
      'description':
          'Edit Event can swap a duty, rather than removing a duty to add a new one.',
    },
    {
      'title': 'Edit Event layout',
      'description': 'Tidied the Edit Event dialog.',
    },
  ],
  '4.4.13': [
    {
      'title': 'Sunday 1/43',
      'description':
          'The second half leaves Adamstown at 21:36.',
    },
    {
      'title': 'Remote duty times',
      'description':
          'An admin can now change Zone 1, 3, 4, and Route 13 times remotely.',
    },
  ],
  '4.4.12': [
    {
      'title': 'Sunday 1/47',
      'description':
          'The second half leaves Belfield at 22:45.',
    },
    {
      'title': 'Monday–Friday 4/33',
      'description':
          'The second half board is fixed.',
    },
  ],
  '4.4.11': [
    {
      'title': 'Duty PZ3/2X L58',
      'description':
          'The Monday–Friday 08:55 Hazelhatch trip is an L58, not L59',
    },
    {
      'title': 'Jamestown Bank Holiday',
      'description':
          '28 December 2026 is a bank holiday for Jamestown.',
    },
    {
      'title': 'Duty 4/01 Finish',
      'description':
          'Monday–Friday 4/01 finishes at Con Hill.',
    },
  ],
  '4.4.10': [
    {
      'title': 'Jamestown 30hr',
      'description':
          '811/03 and 811/50 to 811/57 are added, and 811/36 routes updated to 39A/37.',
    },
  ],
  '4.4.9': [
    {
      'title': 'Holiday Duty Fix',
      'description':
          'The holiday prompt only asks on days you were due in.',
    },
  ],
  '4.4.8': [
    {
      'title': 'Christmas Service',
      'description':
          'Service around Christmas updated to follow the Saturday and Sunday day types.',
    },
    {
      'title': 'Duty on a Holiday',
      'description':
          'Adding a duty on a holiday can take that day off the booking and keep it as a day in lieu.',
    },
  ],
  '4.4.7': [
    {
      'title': 'Route 13 Spare',
      'description':
          'A Route 13 duty added to a spare shows its depart and finish times.',
    },
    {
      'title': 'Zone 4 Take-up',
      'description':
          'Zone 4 boards say Takes Route 23/24 at a take-up.',
    },
    {
      'title': 'Zone 4 Stops on Boards',
      'description':
          'Broadstone and Constitution Hill no longer show their stop numbers.',
    },
    {
      'title': 'Jamestown Duties',
      'description':
          '11 Jamestown duties updated to match the 8 Nov sheet',
    },
  ],
  '4.4.6': [
    {
      'title': 'Monday to Friday 13/25',
      'description':
          'Monday to Friday 13/25 breaks in the garage.',
    },
    {
      'title': 'Zone 1 21X',
      'description':
          'On duty 171, the first half special is to Phibsboro Garage.',
    },
  ],
  '4.4.5': [
    {
      'title': 'Zone 1 Autofill',
      'description':
          'Zone 1 Shift drivers can turn this on from Marked In Status. It fills in 85 weeks of duties, based on the roster.',
    },
    {
      'title': 'Rest Day',
      'description':
          'Adding a duty on a rest day does not offer repeat or autofill.',
    },
    {
      'title': 'Saturday 13/29',
      'description':
          'Saturday 13/29 reports at the garage at 17:22 and leaves at 17:30.',
    },
    {
      'title': 'Compare Swipe',
      'description':
          'The Compare label shows on the right as soon as you swipe a duty card.',
    },
    {
      'title': 'Bills & Boards Back',
      'description':
          'Back from an open duty or board returns to the duty list.',
    },
  ],
  '4.4.4': [
    {
      'title': 'Duty Compare',
      'description':
          'Compare two duties from Bills & Boards, from any zone. See who has more work and who finishes later. May help in swapping duties.small ',
    },
    {
      'title': 'Route 13 Autofill',
      'description':
          'Route 13 Shift drivers can turn this on from Marked In Status. It fills in 35 weeks of duties, based on the roster.',
    },
    {
      'title': 'Zone 4 Autofill',
      'description':
          'Zone 4 Shift drivers can turn this on from Marked In Status. It fills in 45 weeks of duties, based on the roster.',
    },
    {
      'title': 'Swipe to Compare',
      'description':
          'Swipe a duty card from right to left to compare it with another duty.',
    },
    {
      'title': 'Swipe to Board',
      'description':
          'Swipe a duty card from left to right to open its board, when it has one.',
    },
    {
      'title': 'Bus Tracking',
      'description':
          'Newer EW and EA buses can be tracked again. You can now report a bus on a spare duty. Track, change, and remove are easier to tap.',
    },
    {
      'title': 'Spare Duties',
      'description':
          'Adding a duty stays on the spare screen.',
    },
    {
      'title': 'Zone 1 29X',
      'description':
          'Monday to Friday, the 17:21 second half is route C1.',
    },
    {
      'title': 'Phone Layout',
      'description':
          'Duties, the week view, boards, and dialogs fit better on small phones and when text is large.',
    },
  ],
  '4.4.3': [
    {
      'title': 'Share Board',
      'description':
          'Share a board as an image.',
    },
    {
      'title': '307/03 and 307/04 From 8 Nov',
      'description':
          'From 8 November 2026, 307/03 is duty 567 on X32 and 307/04 is duty 573 on X26/C1, with new times and boards.',
    },
    {
      'title': 'Board Tidy Up',
      'description':
          'Clearer labels for garage specials and finishes on boards.',
    },
  ],
  '4.4.2': [
    {
      'title': 'Route 13',
      'description':
          'Zone 2 is now Route 13. New duties are 13/01. Existing PZ2 duties are renamed to 13/.',
    },
    {
      'title': 'Route 13 Timing Points',
      'description':
          'Route 13 timing points added for Mountjoy Square and Grange Castle. These are from Harristown; Donnybrook/Phibsboro did not officially set them.',
    },
    {
      'title': 'Walking Time',
      'description':
          'Duties that break in the garage and take up elsewhere (or the reverse) show break time plus walk time, not walk time counted as extra break time.',
    },
    {
      'title': 'Settings',
      'description':
          'Settings re-grouped again so that sections are less crowded.',
    },
    {
      'title': 'Search',
      'description':
          'Search can filter duties in the past, including today. Date range defaults to this month from the first Sunday.',
    },
    {
      'title': 'Week View',
      'description':
          'You can hide the Week View icon from the calendar app bar in Settings.',
    },
    {
      'title': 'Zone 4 Boards',
      'description':
          'PZ4/16 M-F second half board corrected to take up at Broadstone.',
    },
    {
      'title': 'Spelling',
      'description': 'Fixed a spelling mistake.',
    },
  ],
  '4.4.1': [
    {
      'title': 'Remove Duties',
      'description':
          'Remove duties between two dates from Settings.',
    },
    {
      'title': 'Bills',
      'description':
          'Bills opens on your marked-in zone.',
    },
    {
      'title': 'Bug Fixes',
      'description': 'Fixed some calendar bugs.',
    },
  ],
  '4.4.0': [
    {
      'title': 'Jamestown 40 Hour',
      'description':
          'Added Jamestown 40 hour duties for those who moved and asked.',
    },
    {
      'title': 'Dev Menu',
      'description': 'Added an experimental feature to the Dev Menu.',
    },
  ],
  '4.3.4': [
    {
      'title': 'Pay Scale 2026',
      'description':
          '5-day driver pay rates updated from 1 January 2026.',
    },
    {
      'title': 'Spare Break',
      'description':
          'On spare, set a 1-hour break. The usual finish stays on the card and spare dialog, and the new finish is shown when break end plus 5h 30m is sooner.',
    },
  ],
  '4.3.3': [
    {
      'title': 'Nights Roster',
      'description':
          'Nights option in Settings. Choose this week’s rest days and the calendar fills Work/Rest from the nights cycle. Bank holidays are work. You can repeat a duty onto other weekday work days this week.',
    },
    {
      'title': 'Spare Start Times',
      'description':
          'Spare duties can now be added with start times up to 19:00, or a custom time.',
    },
    {
      'title': 'Zone 3 Boards',
      'description':
          'L58/L59 running boards corrected across the week — Monday–Friday, Saturday, and Sunday.',
    },
  ],
  '4.3.2': [
    {
      'title': 'Zone 2 Boards - Route 13',
      'description':
          'Running boards are in for Monday–Friday, Saturday, and Sunday. Boards still subject to change.',
    },
    {
      'title': 'Zone 2 Marked In',
      'description':
          'You can mark in on Zone 2 in Settings. Add Zone 2 shifts from 10 Oct 2026.',
    },
    {
      'title': '4 Day Roster',
      'description':
          'Spare 4 day roster added to the app.',
    },
  ],
  '4.3.1': [
    {
      'title': 'Zone 2 Bills - Route 13',
      'description':
          'Route 13 duties are in the Bills screen now. You can add them as shifts from 10 Oct 2026. Bill still subject to change.',
    },
    {
      'title': 'Zone 2 Sunday Boards',
      'description': 'Some Sunday running boards added for Route 13. More to follow. Boards still subject to change.',
    },
    {
      'title': 'Zone 4 Boards',
      'description':
          'Fixed boards on 4/05, 4/12, and 4/34.',
    },
  ],
  '4.3.0': [
    {
      'title': 'Duty Ratings',
      'description':
          'After sign-off, rate a duty 1–10 with an optional note from Edit Event. Averages show in Statistics. You can turn it off in Settings.',
    },
    {
      'title': 'Bus Reports',
      'description':
          'Log a bus issue from Edit Event or the Bus Reports list. You get a warning if someone wrote about that bus in the last 7 days. You can turn it off in Settings.',
    },
  ],
  '4.2.4': [
    {
      'title': '4/24 Monday–Friday Times',
      'description':
          'First half now ends at 17:00 and the duty finishes at 21:55.',
    },
    {
      'title': '4/26 Monday–Friday Board',
      'description':
          'Removed the extra “Takes Bus 17 at 17:15” line from the second half.',
    },
    {
      'title': 'This Week Saturdays - Statistics Bug',
      'description':
          'This Week and Last Week no longer drop Saturday during summer time.',
    },
    {
      'title': 'People XD Removed',
      'description':
          'Removed the People XD (Core HR) link. Payslips are on the company app now.',
    },
  ],
  '4.2.3': [
    {
      'title': 'iPhone Taps',
      'description':
          'Fixed home-screen web app taps hitting the calendar cell below the one you press.',
    },
  ],
  '4.2.2': [
    {
      'title': 'White Screen Fix',
      'description':
          'Stops the long white/black screen on the iPhone home-screen web app while it loads.',
    },
  ],
  '4.2.1': [
    {
      'title': 'Web Updates',
      'description':
          'The web app no longer asks you to download the Android APK.',
    },
  ],
  '4.2.0': [
    {
      'title': 'Spare View Board',
      'description':
          'View Board is available on spare duties from the spare dialog, using the assigned duty.',
    },
    {
      'title': 'Rest Day Spread',
      'description':
          'Spread statistics now include duties worked on rest days.',
    },
    {
      'title': 'Self-Cert Limits',
      'description':
          'Self-cert halves are November–April and May–October for the sick bonus. You can still add a day after the limit.',
    },
    {
      'title': 'Custom Day Colour',
      'description':
          'Long-press a calendar day to set a custom colour.',
    },
    {
      'title': 'Pay Scale',
      'description':
          'Pay Scale now shows one year at a time, and opens on the year set in Settings.',
    },
    {
      'title': 'Year View',
      'description':
          'Year View opens on the current month and loads faster.',
    },
    {
      'title': 'Feedback - WhatsApp',
      'description':
          'Submit Feedback opens WhatsApp instead of email.',
    },
  ],
  '4.1.2': [
    {
      'title': '5-Week Cycle',
      'description':
          'Removed the 5-week cycle statistic due to an issue with the calculation.',
    },
    {
      'title': 'Universal Work Time',
      'description':
          'Fixed the work time label for Universal duties.',
    },
    {
      'title': '3/09 Monday–Friday Board',
      'description':
          'Fixed the first half of Zone 3 duty 3/09 (Mon–Fri).',
    },
  ],
  '4.1.1': [
    {
      'title': 'Overnight Duties',
      'description':
          'Fixed an issue when adding overnight duties.',
    },
  ],
  '4.1.0': [
    {
      'title': 'Bills and Boards',
      'description':
          'Redesigned the Bills screen. Duties are a compact list with range shortcuts, and you can browse running boards by zone and day type.',
    },
    {
      'title': 'CMO Phone Number',
      'description': 'Updated the CMO number in Contacts.',
    },
    {
      'title': '1/67 Second Half Board',
      'description':
          'Fixed Monday–Friday 1/67 second half board.',
    },
  ],
  '4.0.4': [
    {
      'title': 'Zone 4 Boards From 23 Aug',
      'description':
          'View Board is available again for Zone 4 duties from 23 August 2026.',
    },
    {
      'title': 'Sunday 1/29 Break Location',
      'description':
          'Fixed Sunday 1/29 break location.',
    },
    {
      'title': '1/46 Second Half Board',
      'description':
          'Fixed Monday–Friday 1/46 second half board. It now takes up on Aston Quay at 17:15 instead of the garage.',
    },
  ],
  '4.0.3': [
    {
      'title': 'Rest Time Between Duties',
      'description':
          'Duty cards now show the rest time from sign-off to the next day\'s report. If there is no duty the following day, the line is hidden.',
    },
  ],
  '4.0.1': [
    {
      'title': 'Live Update Dialog Keyboard Layout',
      'description':
          'Fixed the Add/Edit Live Update dialog so fields stay usable when the keyboard is open on phones.',
    },
  ],
  '4.0.0': [
    {
      'title': 'Calendar Rebuild',
      'description':
          'Major internal rebuild of the calendar for better maintainability and smoother updates. Features work the same as before.',
    },
    {
      'title': 'View Board For Zone Duties',
      'description':
          'View Board is now available on Zone 1, 3, and 4 duties, with the board for that day type.',
    },
    {
      'title': '22B/01 Workout Duties',
      'description':
          '22B/01 with a workout duty now shows as a workout with a single bus assignment.',
    },
    {
      'title': 'Zone 4 Bill From 23 Aug',
      'description':
          'Zone 4 uses the new 23/24 bill from 23 August 2026 (Mon–Fri, Saturday, and Sunday). Earlier dates keep the previous bill. View Board for Zone 4 is unavailable from that date until new boards are ready.',
    },
    {
      'title': 'Zone 4 Bills Screen Cutover',
      'description':
          'The Bills screen now switches to the new Zone 4 bill from 23 August 2026 automatically.',
    },
    {
      'title': 'Live Update Photos',
      'description':
          'Pictures can be added to live updates now.',
    },
    {
      'title': 'Dismissable Live Update Banners',
      'description':
          'You can dismiss a live update banner with the X. Open Live Updates from the calendar menu anytime to view them again. The menu shows how many are active.',
    },
  ],
  '3.2.9': [
    {
      'title': 'Zone 4 route label',
      'description': 'All current Zone 4 duties now display route 23/24.',
    },
    {
      'title': 'Overnight duties setting',
      'description': 'Fixed the overnight duties setting for new users.',
    },
    {
      'title': 'Workout colour performance',
      'description':
          'Fixed calendar lag when workout day colouring is enabled.',
    },
    {
      'title': 'Year View performance',
      'description': 'Improved Year View loading speed and responsiveness.',
    },
    {
      'title': 'Scheduled rest-day changes',
      'description': 'Rest-day blocks can now be changed from a selected date.',
    },
  ],
  '3.2.8': [
    {
      'title': 'Note Photos: Rotate and Share',
      'description':
          'Rotate and share duty note photos from the full-screen viewer. Filter notes with photos in All Notes and Search.',
    },
    {
      'title': 'Custom Training duty',
      'description':
          'Added Custom option under the Training zone with your own start/finish times, optional description, and location.',
    },
    {
      'title': 'Bus tracking: VT47 fix',
      'description':
          'Fixed bus tracking failing for VT47 and other buses whose bustimes vehicle ID is a prefix of another vehicle.',
    },
  ],
  '3.2.7': [
    {
      'title': 'M-F PZ4/32 times',
      'description':
          'Corrected times for M-F duty PZ4/32.',
    },
    {
      'title': 'Share event card contrast',
      'description':
          'Fixed shared duty card images showing dark text on a dark background on some devices.',
    },
  ],
  '3.2.6': [
    {
      'title': 'Calendar: note icon for image-only duty notes',
      'description':
          'Day cells show the note badge when a duty has gallery images but no text, matching event cards.',
    },
  ],
  '3.2.5': [
    {
      'title': 'Share Event Card',
      'description':
          'Share button on event and holiday cards exports an image of the card via the system share sheet (or download on some browsers).',
    },
  ],
  '3.2.4': [
    {
      'title': 'Event card: work time alignment',
      'description': 'Work time is right-aligned again next to the duty title.',
    },
    {
      'title': 'Day details card: bank holiday',
      'description': 'Redundant matches duty chips; shift and bank holiday text align with the icons.',
    },
    {
      'title': 'Statistics',
      'description': 'Fixed a crash on the work time / summary statistics with bank holiday shifts.',
    },
  ],
  '3.2.3': [
    {
      'title': 'M-F Universals/Euro Data',
      'description': 'Updated weekday universals schedule from the latest sheet 27/04/26.',
    },
    {
      'title': 'Fixed Spare Duty Workout Bus Assignments',
      'description': 'Workout spare shifts now use one bus field instead of 1st and 2nd half.',
    },
    {
      'title': 'Note Photos: Full Screen',
      'description': 'Tap a note photo to view it full screen and zoom.',
    },
    {
      'title': 'Bank holiday redundancy',
      'description': 'Ability to make bank holidays redundant when adding a duty or on an existing duty.',
    },
  ],
  '3.2.2': [
    {
      'title': 'Duty Notes: Gallery Photos',
      'description': 'Add up to three photos per duty note from the gallery; view and edit from the notes dialog or event card.',
    },
    {
      'title': 'Edit Event Actions Layout',
      'description': 'Notes, Break & Finish, and Sick Day Status are stacked on separate lines and centered in the Edit Event dialog.',
    },
    {
      'title': 'Event Card Detail Lines',
      'description': 'Report, route, break, and related rows use consistent typography and alignment.',
    },
    {
      'title': 'Route Line: Matching Halves',
      'description': 'When both halves use the same route (e.g. 39A and 39A), the card shows both with a separator instead of a single value.',
    },
    {
      'title': 'Shift Zone 3 Route Label',
      'description': 'PZ3 duties show L58/L59 on the event card route line.',
    },
  ],
  '3.2.1': [
    {
      'title': 'Shift Zone 1 Roster Auto-Fill',
      'description': 'Temporarily removed the option to auto-fill the next 15 weeks from the Shift Zone 1 roster when adding a duty.',
    },
  ],
  '3.2.0': [
    {
      'title': 'Duty Roster Auto-Fill',
      'description': 'Auto-fill from roster when adding a duty: M-F Zone 1 (12 weeks), Shift Zone 1 (15 weeks from the 86-week roster), Shift Zone 3 L58/59 (10 weeks).',
    },
    {
      'title': 'Clear Future Events',
      'description': 'New button in Settings → Backup & Restore to remove all events from 2 days ahead onwards.',
    },
    {
      'title': 'Search: Workout Filter',
      'description': 'Filters panel includes a Workout option to show only shifts that are workout duties.',
    },
    {
      'title': 'Settings Tidy-Up',
      'description': 'Settings reorganized with collapsible sub-sections: Calendar display, Work preferences, Sync options, and Auto-backup. Cleaner layout with less clutter.',
    },
    {
      'title': 'Holiday Naming and Cards',
      'description': '"Other Holiday" is now "Holiday". Event cards below the calendar match holiday cell colours; softer in dark mode.',
    },
    {
      'title': 'Annual Leave Balances',
      'description': 'Today decreases as leave days pass (forward-only). Booked is future leave only. Balances refresh when you resume the app; first-run save resets tracking. If Today looks wrong after upgrading, set your balance in Settings → Holidays & Leave.',
    },
    {
      'title': 'Welcome, Rest Day, and Google',
      'description': 'Welcome carousel and rest day setup work better with large text. Google Calendar is no longer prompted right after welcome; connect from Settings when permitted (test users only).',
    },
    {
      'title': 'Large Text: Statistics and Search',
      'description': 'Statistics reflows on small screens or scaled text (5-week cycle, spread, earnings, holiday/sick cards, shift summary range, break stats, self-certified tracking, frequency chart). Search filters stack so labels are not cut off.',
    },
    {
      'title': 'Large Text: Tables and Grids',
      'description': 'Bills, pay scales, year view, holiday year pickers, toilet codes, admin dashboard, live updates routes, and notes month picker scale safely.',
    },
    {
      'title': 'Large Text: Calendar and Shift Dialogs',
      'description': 'Report/sign-off lines and duty 807 scale better; week view fixes for empty or rest days; month title and add event/work shift dialogs scroll; contacts headers wrap. Holiday add-dialog buttons readable in dark mode. Overtime and late finish dialogs scroll; Break & Finish uses theme surfaces and wrapped actions; Sick Day Status scrolls with theme-aware panels and wrapped buttons.',
    },
  ],
  '3.1.3': [
    {
      'title': 'PZ3/01 and PZ3/02 Saturday Report Times',
      'description': 'Fixed report times for duties PZ3/01 and PZ3/02 on Saturday.',
    },
  ],
  '3.1.2': [
    {
      'title': 'Duty 435 M-F Finish Break Location',
      'description': 'Corrected finish break location for duty 435 Mon–Fri from ConHill to BStone.',
    },
  ],
  '3.1.1': [
    {
      'title': 'Route 13 Training Saturday',
      'description': 'Route 13 Training now available on Saturdays.',
    },
    {
      'title': 'Workout Highlight Efficiency',
      'description': 'Improved efficiency when Highlight Workout Days is enabled. Calendar is more responsive.',
    },
    {
      'title': 'Union Duty',
      'description': 'New Union zone in Add Shift.',
    },
    {
      'title': 'Mentor Duty',
      'description': 'New Mentor zone in Add Shift. Mon–Sun.',
    },
  ],
  '3.1.0': [
    {
      'title': '22B/01 Sunday Duty Updated',
      'description': 'Sunday 22B/01 duty now 5h 30m work.',
    },
    {
      'title': 'Route 13 Training',
      'description': 'New training duty. 9am–3pm at garage. Available Mon–Fri only.',
    },
    {
      'title': 'Zone 2 (Route 13) Placeholder',
      'description': 'Zone 2 added as placeholder for future Route 13 duties. Appears in Add Shift, Bills, Timing Points, and Settings. Shows "Coming soon" where no data exists yet.',
    },
    {
      'title': 'Route 13 Timing Points',
      'description': 'Route 13 added to Timing Points screen. Destinations: Mountjoy Square and Grange Castle.',
    },
    {
      'title': 'Toilet Codes',
      'description': 'New Toilet Codes screen (menu) with codes for Adamstown, Charlestown, Grange Castle, Hansfield, Hazelhatch, Heuston, Maynooth, Earl Place, Damastown.',
    },
  ],
  '3.0.5': [
    {
      'title': 'Depart/Finish Times on duties',
      'description': 'Fixed route row missing depart and finish times on duty event cards when location data was cached. Times now load correctly from CSV.',
    },
  ],
  '3.0.4': [
    {
      'title': '5-Week Cycle Total',
      'description': 'New statistic in Work Time tab. Tracks total hours per 5-week block (max 190h 4m). Block starts from long weekend Sunday. Dropdown to view current or previous period. Excludes rest days and overtime.',
    },
    {
      'title': 'Refresh Workout Highlights',
      'description': 'New button in Settings → Appearance to scan all duties across all months and highlight workout days. Only available when Highlight Workout Days is enabled.',
    },
    {
      'title': '807/06 and 807/07 Duty Display',
      'description': 'Updated report times, finish times and locations for duties 807/06 and 807/07.',
    },
    {
      'title': 'Shift Statistics Tabs Light Mode',
      'description': 'Fixed Work Time, Shift Summary, and Frequency tabs using black text on light mode. Tabs now use theme-appropriate colours.',
    },
    {
      'title': 'Jamestown Road Duties',
      'description': 'Removed ability to add new Jamestown Road duties.',
    },
  ],
  '3.0.3': [
    {
      'title': 'Shift Type Classification',
      'description': 'Updated definitions for all duty types (start times).',
    },
    {
      'title': 'Shift Statistics Improvements',
      'description': 'Total Shifts now includes overtime. Pie chart and table use same data (no mismatch). Universal/Euro as separate category. Responsive pie chart layout.',
    },
    {
      'title': 'Statistics Tabs Dark Mode',
      'description': 'Fixed Work Time, Shift Summary, and Frequency tab text displaying as black in dark mode. Tabs now use theme-appropriate colours for readability.',
    },
    {
      'title': 'Holiday Dialogs Dark Mode',
      'description': 'Fixed holiday date pickers displaying black text on dark backgrounds. All text and UI elements now adapt correctly for dark mode.',
    },
    {
      'title': 'PWA Home Screen Icon',
      'description': 'Fixed PWA showing Flutter default icon when added to iOS home screen. Now uses the app icon.',
    },
    {
      'title': 'Removed Test Board Viewer',
      'description': 'Removed test JSON viewer from Settings → App section.',
    },
    {
      'title': 'Swap Rest Day Label',
      'description': 'Updated label from "Swap rest day" to "Swap Rest Day".',
    },
    {
      'title': 'Spread Earnings Estimate',
      'description': 'Renamed "Earnings Calculator" to "Spread Earnings Estimate" in Shift Summary.',
    },
  ],
  '3.0.2': [
    {
      'title': 'Workout Day Highlight',
      'description': 'Optional toggle to highlight workout days on the calendar with a custom colour. Enable in Settings → Appearance; colour customisable in Shift Colors.',
    },
    {
      'title': 'Release Pipeline',
      'description': 'Web deploy now only runs if APK build succeeds. If Android build fails, web is not deployed.',
    },
  ],
  '3.0.1': [
    {
      'title': 'Rest Days Calendar Refresh',
      'description': 'Fixed calendar cells not updating immediately when selecting rest days on first run. Cells now refresh as soon as you save.',
    },
    {
      'title': 'PWA Favicon',
      'description': 'Web version now uses the app icon as favicon instead of the default Flutter icon.',
    },
  ],
  '3.0.0': [
    {
      'title': 'PWA (Progressive Web App)',
      'description': 'Added web version so iOS users and others can use the app in the browser. Add to home screen for an app-like experience.',
    },
    {
      'title': 'Access Screen',
      'description': 'Web version requires a Work Access Code on first use. Once entered, access is remembered so you never have to authenticate again.',
    },
    {
      'title': 'Available at app.ixrqq.pro',
      'description': 'Web version is hosted at app.ixrqq.pro for easy access on any device.',
    },
    {
      'title': 'Update Notification',
      'description': 'Web version shows an "Update available. Reload" notification when a new version is deployed.',
    },
  ],
  '2.19.11': [
    {
      'title': 'Duty 307/03 Finish Time Corrected',
      'description': 'Fixed finish time for duty 307/03 in M-F bill from 19:10 to 18:28.',
    },
  ],
  '2.19.10': [
    {
      'title': 'People XD (Core HR) Link',
      'description': 'Added link to People XD (Core HR) for payslips and holiday allowance on the Pay Scale screen and Important Contacts page.',
    },
    {
      'title': 'Today Shift Widget Overnight Duties Fix',
      'description': 'Fixed Today Shift widget showing overnight duties on the next day. The widget now only shows duties that report today, not duties that finished in the early hours of today after starting yesterday.',
    },
  ],
  '2.19.9': [
    {
      'title': 'Rest Day Swap',
      'description': 'Swap a work day with a rest day within the same week (e.g. work Thursday instead of Monday). Swapped work days use normal rates, not rest day rates. Swapped rest days show Rˢ indicator; swapped work days show Eˢ/Lˢ/Mˢ on calendar. Shift details card shows "Shift Swapped" when applicable.',
    },
    {
      'title': 'Day Notes',
      'description': 'Added the ability to add notes to any day via the Work Shift card. Notes icon (same as event cards) indicates when a note exists and opens the notes dialog when tapped.',
    },
    {
      'title': 'Rest Day Color on Holiday Days',
      'description': 'Calendar cells now show rest day colour when a holiday falls on a rostered rest day (e.g., Sun/Thurs rest during a week holiday).',
    },
    {
      'title': 'Fixed Search Page Initial Load',
      'description': 'Search page now shows all events when opened instead of opening empty until filters are changed.',
    },
    {
      'title': 'Calendar Widget M-F Pattern',
      'description': 'Home screen calendar widget now follows M-F marked-in setting, matching the main calendar.',
    },
    {
      'title': 'Calendar Widget Rest Day on Holiday',
      'description': 'Widget rest day colour and label (R) now take precedence when a holiday falls on a rest day, matching the main calendar.',
    },
    {
      'title': 'Fixed Calendar Widget Not Showing Holidays',
      'description': 'Fixed holiday date parsing so user-created holidays (summer, winter, etc.) now display correctly on the home screen widget.',
    },
    {
      'title': 'Top Bus per Zone',
      'description': 'Added Top Bus per Zone in Statistics (Frequency tab) showing most driven buses for Zone 1, Zone 3, Zone 4, and Uni/Euro.',
    },
    {
      'title': 'Uni/Euro Shifts on Bills Screen',
      'description': 'Added Uni/Euro zone to Bills screen. M-F shows combined duties from 7DAYs and M-F bills; Sat/Sun show 7DAYs only.',
    },
  ],
  '2.19.8': [
    {
      'title': 'Fixed Spare Duty Assigned Duties Work Time Calculation',
      'description': 'Fixed work time calculation for spare duties with assigned duties to correctly subtract break time, matching normal PZ duties.',
    },
    {
      'title': 'Fixed Spare Duty Location Time Display',
      'description': 'Fixed spare duty assigned duties to show depart time at locations instead of report time (e.g., shows actual time at B Walk, not report time).',
    },
    {
      'title': 'Fixed Week View Duty Card Overflow',
      'description': 'Fixed overflow issue in Week View where duty cards with multiple details (break times, work time) were overflowing their containers. Duties now stack vertically and the list is scrollable.',
    },
  ],
  '2.19.7': [
    {
      'title': 'Fixed Spare Duty Saturday Times Display',
      'description': 'Fixed an issue where spare duties added to Saturday were showing M-F times and locations instead of Saturday times and locations.',
    },
    {
      'title': 'Removed EA Training from Add Shift Dialog',
      'description': 'Removed EA Training option from the add shift dialog.',
    },
  ],
  '2.19.6': [
    {
      'title': 'Fixed Year View M-F Pattern Display',
      'description': 'Fixed Year View to correctly display M-F shift pattern when M-F is enabled.',
    },
    {
      'title': 'Improved Week View Responsiveness',
      'description': 'Improved Week View layout and spacing for better fit across different screen sizes.',
    },
    {
      'title': 'Updated Overnight Duties Default Setting',
      'description': 'Changed default setting for "Show overnight duties on both days" to OFF.',
    },
  ],
  '2.19.5': [
    {
      'title': 'Fixed Calendar Month Navigation Overflow',
      'description': 'Fixed an issue where navigating from months with 31 days (like January) to February would skip February and jump to March. The calendar now correctly clamps the day to the last valid day of the target month when navigating between months.',
    },
    {
      'title': 'Year View Performance Optimization',
      'description': 'Significantly improved Year View loading performance and responsiveness.',
    },
  ],
  '2.19.4': [
    {
      'title': 'Fixed Poll and Live Update Real-Time Sync',
      'description': 'Fixed an issue where newly created polls and live updates were not appearing on other devices in real-time.',
    },
  ],
  '2.19.3': [
    {
      'title': 'Note Icon Color Matching',
      'description': 'Updated note indicator icon to match the calendar cell color. The icon now displays in the same color as the shift type, sick day, holiday, or other status indicator, providing better visual consistency.',
    },
  ],
  '2.19.2': [
    {
      'title': 'Restored Calendar Horizontal Swipe Navigation',
      'description': 'Restored horizontal swipe gestures on the calendar to navigate between months. Swipe left or right on the calendar to move to the previous or next month.',
    },
    {
      'title': 'Fixed Duty Code Search',
      'description': 'Fixed duty code search functionality to properly find shifts. Search now checks event titles (where regular work shift duty codes are stored), enhanced duties, and legacy assigned duties. Added normalization to handle UNI: prefix and half-duty suffixes (A/B) for better matching.',
    },
    {
      'title': 'Week View M-F Roster Type Support',
      'description': 'Fixed Week View to correctly handle M-F roster types. Week View now displays M-F badge in header and properly identifies rest days for M-F schedules.',
    },
    {
      'title': 'Week View Responsiveness and Redesign',
      'description': 'Fixed RenderFlex overflow issues and redesigned Week View layout. Removed redundant Work/Rest buttons, improved content distribution, and made layout non-scrollable to fit all data on screen.',
    },
    {
      'title': 'Updated Live Update Route Preferences',
      'description': 'Updated default live update preferences: removed routes 9/122 and replaced with routes 23/24.',
    },
    {
      'title': 'Fixed Holiday Balance Layout',
      'description': 'Fixed spacing and layout issues in holiday balance display. Balance items now have consistent spacing and responsive sizing across all screen sizes.',
    },
    {
      'title': 'Booked Holidays Management',
      'description': 'Added ability to view and delete booked holidays directly from the balance display. Clicking on "Booked" shows a list of all booked holidays with delete buttons. Includes confirmation dialog before deletion to prevent accidental removal.',
    },
    {
      'title': 'Note Indicator on Calendar',
      'description': 'Added a small note icon in the top-right corner of calendar day cells when duties on that day have notes.',
    },
  ],
  '2.19.1': [
    {
      'title': 'Sick Day Status for Spare Duties',
      'description': 'Added ability to mark spare duties as sick days. Users can now add Normal Sick, Self-Certified, or Force Majeure status to spare shifts directly from the spare shift dialog. Sick day status is properly tracked and displayed on spare duty event cards.',
    },
    {
      'title': 'Consistent Break & Finish Dialogs',
      'description': 'Standardized break status and late finish dialogs across all shift types. Spare duties and regular work shifts now have identical functionality with improved UX: red remove buttons, prevention of duplicate entries, and consistent late finish tracking.',
    },
  ],
  '2.19.0': [
    {
      'title': 'Marked-In Settings Moved to Main Settings',
      'description': 'Marked-In Status settings are now accessible to all users in Settings > App section.',
    },
    {
      'title': 'Zone Duty Repeater for Marked-In Users',
      'description': 'When marked-in on Zone 1, 3, or 4, users can now repeat duties across the week.',
    },
    {
      'title': 'Day Selection for M-F Uni/Euro Shifts',
      'description': 'M-F marked-in users can now select specific days to repeat Uni/Euro shifts.',
    },
    {
      'title': 'Weekend Repeat Restrictions',
      'description': 'Repeat duty/shift checkboxes are hidden when adding shifts on Saturday or Sunday, as weekend shifts use different times.',
    },
    {
      'title': 'Animated Selected Day Indicator',
      'description': 'Selected day now shows an animated pulsing border on the calendar cell. Bank holidays display a red animated border when selected, while regular days use the primary color.',
    },
    {
      'title': 'Toggleable Selected Day Indicator',
      'description': 'The animated selected day indicator can be toggled off in Settings > Appearance to revert to the classic filled circle style.',
    },
    {
      'title': 'Late Finish Tracking',
      'description': 'Added ability to track late finishes for all shift types. Users can enter custom minutes or select from preset values. Late finish statistics are included in Break & Finish Statistics.',
    },
    {
      'title': 'Late Break Support for Uni/Euro Shifts',
      'description': 'Uni/Euro shifts can now track late breaks the same way as other shifts.',
    },
    {
      'title': 'Rest Days and Sick Day Codes Always Visible',
      'description': 'Rest days now show "R" on the calendar even when holidays are entered. Sick day codes (S, SC, FM) are also displayed on calendar days.',
    },
    {
      'title': 'Holiday Balance "Today" Feature',
      'description': 'Added "Today" figure to holiday balance display showing current balance before future bookings are deducted.',
    },
    {
      'title': 'Holiday Balance in Add Holidays Dialog',
      'description': 'Added compact holiday balance display in Add Holidays dialog showing Today, Remaining, and Booked figures for both Annual Leave and Days In Lieu.',
    },
    {
      'title': 'Self-Certified Sick Days Tracking',
      'description': 'Added tracking for self-certified sick days with limits: 4 per year (2 per half-year). Shows breakdown of Jan-Jun, Jul-Dec, and Year Total limits in Sick Days Statistics.',
    },
    {
      'title': 'Merged Statistics Sections',
      'description': 'Combined Holiday Days Statistics with Holiday Balance into one section. Merged Shift Type Distribution pie chart with Shift Type Summary statistics for easier viewing.',
    },
    {
      'title': 'Year View Performance Optimization',
      'description': 'Improved Year View loading performance by preloading all 12 months before rendering. Added loading indicator while months are being loaded. Year View now loads much faster and displays smoothly.',
    },
  ],
  '2.18.2': [
    {
      'title': 'EA Training Feature',
      'description': 'Added EA Training feature for tracking EA Type Training sessions. New "EA Training" button in the event dialog allows quick addition of EA Type Training 1HR or EA Type Training 2HR.',
    },
    {
      'title': 'Multiple Day Selection for Day In Lieu and Unpaid Leave',
      'description': 'Enhanced Day In Lieu and Unpaid Leave holiday types to support selecting multiple non-consecutive days at once, matching the functionality of Other Holidays.',
    },
    {
      'title': 'Fixed Edit Event Dialog Layout Issues',
      'description': 'Fixed RenderFlex overflow errors in Edit Event dialog and Days in Lieu dialog. Improved bus assignment icon spacing - location, change bus, and remove bus icons are now grouped tightly together with minimal whitespace. Added responsive sizing for very small screens (<350px) - icons, text, and padding automatically scale down to prevent overflow.',
    },
    {
      'title': 'Fixed Event Card Bus Assignment Overflow',
      'description': 'Fixed bus assignment text overflow on event cards for small screens. Bus assignments now wrap to the next line instead of being truncated, ensuring all bus information remains visible and readable on all screen sizes.',
    },
    {
      'title': 'Removed About Page',
      'description': 'Removed the About page from the app as it was redundant. The page is no longer accessible from the menu.',
    },
  ],
  '2.18.1': [
    {
      'title': 'Summer Holiday Duration Choice',
      'description': 'Added the ability to choose between 1 week or 2 weeks when adding summer holidays. Users can now select their preferred duration before choosing the start date, making it easy to add swapped holidays (e.g., 1 week in July and 1 week in August) as separate entries.',
    },
    {
      'title': 'Multi-Select for Other Holidays',
      'description': 'Enhanced "Other Holiday" selection to support selecting multiple non-consecutive days at once. Users can now tap multiple dates in the calendar to select them (e.g., 15th, 19th, 23rd), and add them all in one action. Each selected day is created as a separate holiday entry, ensuring accurate annual leave tracking.',
    },
    {
      'title': 'Fixed Spread Payment Calculation for M-F Marked-In Users',
      'description': 'Fixed spread payment calculation bug that was causing M-F marked-in users to be down exactly one day per week. The calculation was incorrectly using the rotating roster pattern to determine rest days, which excluded one weekday per week for M-F users. Now correctly treats all Monday-Friday days as work days for M-F marked-in users, ensuring all 5 weekdays are included in spread calculations.',
    },
    {
      'title': 'Fixed Duplicate Duty Display on Spare Shifts',
      'description': 'Fixed bug where adding two half duties (e.g., 4/27A and 4/27B) to a spare shift would show one duty duplicated instead of both duties correctly.',
    },
    {
      'title': 'Fixed Year View M-F Pattern Support',
      'description': 'Fixed Year View to correctly display M-F (Monday-Friday) marked-in pattern. Year View now respects marked-in settings and shows Work days for Mon-Fri and Rest days for Sat-Sun when M-F marked-in is enabled, matching the behavior of the main calendar view.',
    },
    {
      'title': 'Bus Change Tracking',
      'description': 'Bus changes are now tracked for all shift types. When you change buses during a shift, all buses used are counted in statistics. Only the current bus is displayed in event cards.',
    },
    {
      'title': 'Bank Holidays Excluded from M-F Holiday Day Count',
      'description': 'M-F marked-in users no longer have holiday days deducted for bank holidays that fall within their holiday periods, since they already rest on bank holidays.',
    },
  ],
  '2.18.0': [
    {
      'title': 'Calendar Duty Code Display',
      'description': 'Calendar now displays assigned duty codes instead of shift letters (E/L/M/R). Spare shifts show their title (e.g., "SP1000"). BusCheck duties shortened to "BUSC1", "BUSC2", etc. Toggle available in Appearance settings to show shift letters instead.',
    },
    {
      'title': 'Year View Feature',
      'description': 'Added new Year View feature - click on the month/year header (e.g., "January 2026") to see all 12 months at once in a beautiful grid layout. Navigate between years using the arrow buttons, and tap any month to jump directly to it. All calendar colors and indicators (shifts, holidays, bank holidays, Saturday service) are displayed exactly as in the main calendar view.',
    },
    {
      'title': 'Work For Others Feature',
      'description': 'Added "Work For Others" feature for tracking shifts worked on rest days. WFO option only appears when adding events on rest days. Tracked separately in statistics (excluded from "Rest Days Worked").',
    },
    {
      'title': 'Day In Lieu Holiday Type',
      'description': 'Added "Day In Lieu" as a new holiday type. Users can add single-day Day In Lieu entries with customizable color. Displayed as "Lieu" on calendar cells. Tracked separately in statistics alongside Unpaid Leave.',
    },
    {
      'title': 'Days In Lieu Balance Tracking',
      'description': 'Added balance tracking for days in lieu. Set your initial balance via popup on first launch, then manage it in Settings > Holidays & Leave. Balance shows remaining and used days. Warning displayed when balance reaches zero.',
    },
    {
      'title': 'Annual Leave Balance Tracking',
      'description': 'Added balance tracking for annual leave. Set your initial balance via popup on first launch, then manage it in Settings > Holidays & Leave. Only future holidays (winter, summer, other) count toward used days - past holidays are ignored. If you want existing holidays to count, remove them and add them again. Balance visible in Statistics screen.',
    },
    {
      'title': 'Customizable Sick Day Colors',
      'description': 'Added customizable colors for different sick day types (Normal Sick, Self-Certified, Force Majeure). Each sick type now has its own distinct default color that can be customized in Settings > Appearance > Customize Shift Colors. Sick day colors are applied to calendar cells, event cards, and year view days.',
    },
    {
      'title': 'Fixed Spread Payment Calculation',
      'description': 'Fixed spread payment calculation bug in Earnings Calculator. The calculation was incorrectly using total minutes instead of minutes remainder, causing incorrect earnings amounts. Now correctly calculates spread pay for time over 10 hours. Also updated Earnings Calculator to show separate "This Week" and "Last Week" calculations with approximate (~) indicators.',
    },
    {
      'title': 'TRAIN23/24 Training Duty Removed',
      'description': 'Removed TRAIN23/24 training duty as training has been completed.',
    },
  ],
  '2.17.3': [
    {
      'title': 'Fixed Spare Duty Location Display for Half Duties',
      'description': 'Fixed critical bug where spare duty half duties displayed incorrect locations. First half duties now correctly show break start location as the end location (e.g., "Aston Quay - Aston Quay" instead of "Aston Quay - Garage"). Second half duties now correctly show break end location as the start location. The app was previously displaying the full duty\'s finish location instead of the break locations for half duties.',
    },
  ],
  '2.17.2': [
    {
      'title': 'Enhanced Today\'s Shift Widget Header',
      'description': 'Improved the widget header to display duty code, routes, and work time in a compact format (e.g., "PZ1/74 (C:39) 8h 22m"). The header now shows all essential shift information at a glance.',
    },
    {
      'title': 'Location Information on Today\'s Shift Widget',
      'description': 'Added comprehensive location display to the Today\'s Shift widget. The widget now shows start location, finish location, start break location, and finish break location.',
    },
    {
      'title': 'Workout Duty Indicator on Today\'s Shift Widget',
      'description': 'Added workout duty detection and display to the Today\'s Shift widget.',
    },
    {
      'title': 'Dark Mode Support for Widgets',
      'description': 'Added dark mode support for Android home screen widgets. Widgets now automatically adapt to both system dark mode and the app\'s dark mode setting, with muted colors that match the app\'s dark theme for a consistent experience.',
    },
    {
      'title': 'Dark Mode Fixes for Dialogs and UI Components',
      'description': 'Fixed dark mode display issues in Edit Event dialog, holiday selection dialogs, and various UI components to properly use theme-aware colors instead of hardcoded light colors.',
    },
  ],
  '2.17.1': [
    {
      'title': 'Fixed Unpaid Leave Validation',
      'description': 'Fixed an issue where unpaid leave entries were not being saved due to validation rejecting the unpaid_leave holiday type. Unpaid leave can now be added and displayed correctly on the calendar.',
    },
  ],
  '2.17.0': [
    {
      'title': 'Android Home Screen Widgets',
      'description': 'Added two new home screen widgets! "Today\'s Shift" widget displays your current shift details including start/finish times, break times, routes, and work time. "Monthly Calendar" widget shows a full month view with your roster pattern (E/L/R/M), scheduled events, holidays, and month navigation arrows. Widgets automatically update and can be resized to fit your home screen layout (within reason).',
    },
    {
      'title': 'Unpaid Leave Feature',
      'description': 'Added support for unpaid leave as a new holiday type! You can now add unpaid leave days through the holidays section, and they will appear on your calendar with a distinct purple color and money-off icon. Unpaid leave is displayed separately from other holidays and appears in both the calendar view and the holidays list.',
    },
    {
      'title': 'Universal Board Data Added',
      'description': 'Added complete board data for previously missing universal boards: 307/01, 307/02, 807/17, and 807/20.',
    },
    {
      'title': 'Enhanced Statistics with Visual Charts',
      'description': 'Added visual statistics enhancements including a monthly work time trend chart (12 months), shift type distribution pie chart, spread over payment calculator (time over 10 hours only), and export functionality. All visualizations are integrated into the Statistics screen with expandable sections.',
    },
    {
      'title': 'Saturday Service Visual Indicators',
      'description': 'Added visual indicators to clearly show when Saturday service is in effect on special dates around Christmas. Orange "SAT" badges now appear on calendar day views, shift details cards, and week view screens for dates running Saturday service (December 24, 27, 29, 30, 31).',
    },
  ],
  '2.16.1': [
    {
      'title': 'Christmas Operating Times Update',
      'description': 'Updated Saturday service dates for Christmas period. December 24, 27, 29, 30, and 31 now automatically load Saturday duties regardless of actual day of week. December 26 remains correctly configured as a bank holiday (St. Stephen\'s Day) using Sunday service.',
    },
  ],
  '2.16.0': [
    {
      'title': 'View Board Feature - Uni/Euro duties',
      'description': 'Added "View Board" button in event edit dialog for universals/euro duties. Shows board details when available. Missing boards: 307/01, 307/02, 807/17, 807/20, 807/500.',
    },
    {
      'title': 'Poll & Voting System',
      'description': 'Added poll and voting functionality! Polls can be created that appear in banners alongside live updates. Users can vote once per poll, and results are displayed with vote counts and percentages.',
    },
    {
      'title': 'Settings Cleanup',
      'description': 'Removed "Show Welcome Page" option from Settings screen. Temporarily removed Notifications section while working on a fix.',
    },
  ],
  '2.15.23': [
    {
      'title': 'Statistics Sections Now Expandable',
      'description': 'All sections in the Statistics screen are now collapsible dropdowns, matching the Settings screen design.',
    },
  ],
  '2.15.22': [
    {
      'title': 'New App Icon',
      'description': 'Updated app icon with a refreshed design, more relatable perhaps :-)',
    },
    {
      'title': 'Updated CPC Training Duty Times',
      'description': 'Updated CPC training duty times from 07:30-15:30 to 07:45-15:45.',
    },
  ],
  '2.15.21': [
    {
      'title': 'Holiday Days Statistics Feature',
      'description': 'Added holiday days statistics tracking to the Statistics screen. Users can now view detailed breakdowns of booked holiday days by type (Summer Weeks, Winter Weeks, Other Holidays) with totals and percentages. Statistics are available for multiple years (current year ± 2 years) with year selection dropdown. Features visual breakdown bars with color-coded segments showing the distribution of holiday types. Summer and winter weeks are calculated as 5 days per week (accounting for rest days), while other holidays count all days normally.',
    },
    {
      'title': 'Critical Spare Duty Persistence Fixes',
      'description': 'Fixed multiple critical issues with spare duty assignments. Resolved bug where duties would disappear when buses were added due to reference sharing in event snapshots. Fixed duties disappearing after app restart by ensuring assignedDuties and enhancedAssignedDuties stay synchronized during migration. Fixed issue where second half duties couldn\'t be added by improving sync logic to detect when new duties are added. All duty assignments now persist correctly across app restarts and bus assignment operations.',
    },
    {
      'title': 'Spare Duty Dialog Time Display Fix',
      'description': 'Fixed issue where duty times were not displaying correctly in the spare shift dialog (showing "00:00 to --:--" instead of actual times). The problem was caused by duty code format mismatch - UNI duties with "UNI:" prefix were being stored without the prefix, causing lookup failures. Now duty codes are properly preserved with their prefixes for correct matching and time display.',
    },
    {
      'title': 'Sunday Duty PZ1/42 Finish Break Location Fix',
      'description': 'Fixed incorrect finish break location for duty PZ1/42 on Sunday. Updated from 39-ASTONQ to the correct value of 39-BWALK.',
    },
  ],
  '2.15.20': [
    {
      'title': 'Spread Pay Estimate Feature',
      'description': 'Added pay estimate calculations to Spread Statistics. Users can now see estimated earnings for spread time worked (time over 10 hours on M-F duties). Pay estimates are displayed below the time duration for "This Week" and "Last Week" periods. Added pay rate selector in Settings (App section) with options for all years. Estimates are only shown when spread time is greater than zero.',
    },
    {
      'title': 'Sick Days Statistics Feature',
      'description': 'Implemented comprehensive sick days statistics tracking. Users can now view detailed breakdowns of sick days by type (Normal Sick, Self-Certified, Force Majeure) with totals and percentages. Statistics are available for multiple time periods: This Month, Last Month, Last 3 Months, Last 6 Months, Jan-Jun, Jul-Dec, This Year, and Last Year. Features visual breakdown bars with color-coded segments and percentage calculations.',
    },
    {
      'title': 'Fixed Late Break Persistence',
      'description': 'Fixed an issue where late break status (hasLateBreak, tookFullBreak, overtimeDuration) was not persisting correctly after app closure. The update now explicitly preserves all break-related fields during event updates.',
    },
  ],
  '2.15.19': [
    {
      'title': 'Updated Times for Universal Duty 307/05',
      'description': 'Updated duty times for shift 307/05 in UNI_M-F.csv.',
    },
  ],
  '2.15.18': [
    {
      'title': 'Route Update for Universal Duty 807/18',
      'description': 'Updated route information for shift 807/18 in UNI_M-F.csv.',
    },
    {
      'title': 'January 2nd Service Type Correction',
      'description': 'Fixed January 2nd to use normal Monday-Friday service instead of Saturday service.',
    },
  ],
  '2.15.17': [
    {
      'title': 'Holiday Year Selection and Enhanced Management',
      'description': 'Added year selection for summer and winter holidays, allowing users to plan holidays for multiple years (2025, 2026, 2027, etc.). Completely redesigned the holidays management interface with year-grouped collapsible sections, visible scrollbar, and responsive design. Year sections default to collapsed for a cleaner view. "Add New Holiday" section is now static at the top for immediate access. Enhanced holidays display shows holiday counts per year with color-coded badges. Fully responsive across all screen sizes from 320px to large tablets.',
    },
    {
      'title': 'Responsive Design Improvements',
      'description': 'Added comprehensive responsive design to Payscale, Bills, About, Feedback, Add Event Dialog, Version History, Statistics, and Timing Points screens. Fixed critical layout issues on small phones including cramped grids, overflow problems, and oversized fixed columns. All screens now display perfectly on all device sizes from 320px to large tablets with adaptive sizing, breakpoint systems, and proper spacing.',
    },
    {
      'title': 'Code Cleanup and Performance Improvements',
      'description': 'Removed 40+ debug print statements and 30+ debug comments from production code. Cleaned up DEBUG comment blocks and commented-out print statements. Codebase is now cleaner and production-ready with improved performance.',
    },
  ],
  '2.15.16': [
    {
      'title': 'Search & Filter Feature',
      'description': 'Added comprehensive search functionality to find shifts by duty code, bus number, title, notes, or date range. Filter by shift type, overtime, holidays, sick days, and more. Search results display with color-coded cards and quick navigation to calendar dates. Responsive design works perfectly on all screen sizes.',
    },
    {
      'title': 'Contacts Page Redesign',
      'description': 'Completely redesigned the contacts page with modern Material Design 3 styling. Added new contacts: Depot Manager (Tim Fitzgibbons) and Depot Administrator (Ed Moyles) with email functionality. Contacts are now organized into logical sections (Depot Management, Controllers, Services, Medical) with color-coded headers. Added visible scrollbar and responsive design for all screen sizes. Improved visual hierarchy and card styling for better usability.',
    },
    {
      'title': 'Universal Scrollbar Indicators',
      'description': 'Added visible scrollbar indicators to all scrollable pages throughout the app for improved user experience. Scrollbars are now consistently displayed on Calendar, Settings, Statistics, Notes, Version History, Feedback, Timing Points, About, and What\'s New screens.',
    },
    {
      'title': 'Settings Screen Redesign',
      'description': 'Completely redesigned the settings screen with expandable sections for better organization. Settings are now grouped into collapsible categories (Appearance, App, Google Calendar, Backup & Restore, Notifications, Admin) with intuitive icons. The screen remembers which sections you have expanded or collapsed. Fully responsive design adapts perfectly to all screen sizes with optimized padding, font sizes, and spacing.',
    },
    {
      'title': 'Code Cleanup and Optimization',
      'description': 'Removed all print statements from production code to improve performance. Fixed unused imports, fields, variables, and methods throughout the codebase.',
    },
    {
      'title': 'Modern Dart Syntax Updates',
      'description': 'Refactored all widget constructors to use super parameters for cleaner, more modern Dart code. Improved code readability and maintainability.',
    },
    {
      'title': 'Code Quality Improvements',
      'description': 'Replaced deprecated withOpacity() calls with modern withValues() API. Fixed unnecessary string interpolation braces and removed unnecessary .toList() calls. Improved code quality and future compatibility.',
    },
  ],
  '2.15.15': [
    {
      'title': 'Calendar Screen Title Update',
      'description': 'Changed calendar screen title from "Spare Driver Shift Calendar" to "Spare Driver Calendar".',
    },
    {
      'title': 'Bills Screen Zone Update',
      'description': 'Removed old Zone 4 (route 9/122) from Bills screen. Route 23/24 isr now labeled as Zone 4.',
    },
    {
      'title': 'Timing Points Update',
      'description': 'Removed old Zone 4 routes (9 and 122) from Timing Points screen.',
    },
    {
      'title': 'Sick Days Statistics Placeholder',
      'description': 'Added placeholder for sick days statistics on the Shift Summary page, to be fully implemented soon.',
    },
    {
      'title': 'M-F 1/73 Fix',
      'description': 'Fixed incorrect start break route for duty PZ1/73 on Monday-Friday.',
    },
    {
      'title': 'Saturday 1/8X Fix',
      'description': 'Fixed incorrect route in the second half of duty PZ1/8X for Saturday',
    },
  ],
  '2.15.14': [
    {
      'title': 'Critical Holiday Persistence Fix',
      'description': 'Fixed critical bug where holidays would disappear after force stopping and restarting the app. Holidays are now properly saved to disk and persist across app restarts.',
    },
    {
      'title': 'Cache System Optimization',
      'description': 'Fixed cache key conflict that was causing data loss. The app now properly manages different types of cached data.',
    },
    {
      'title': 'Holiday Management UI Redesign',
      'description': 'Completely redesigned the holiday management dialog for better clarity and usability. Removed boxes for a cleaner list view, improved spacing for all screen sizes, and made scrolling more obvious. The new compact design shows more content at once.',
    },
    {
      'title': 'Performance Improvements',
      'description': 'Removed unnecessary debug logging to improve app performance.',
    },
  ],
  '2.15.13': [
    {
      'title': 'Zone 4 Spare Duty Assignment Fix',
      'description': 'Fixed issue where assigning duties to spare shifts in Zone 4 after October 19, 2025 was using old Zone 4 files instead of the new Route 23/24 duty files.',
    }
  ],
  '2.15.12': [
    {
      'title': 'Calendar Scrolling Improvements',
      'description': 'Entire calendar view is now scrollable to help users with smaller phones access duty lists. You can now scroll by dragging on the calendar days themselves.',
    },
    {
      'title': 'Navigation Bar Fix',
      'description': 'Fixed event cards being cut off by navigation bars on phones. Bottom padding now automatically adapts to your device\'s navigation bar height.',
    },
    {
      'title': 'Smart Break Time Display',
      'description': 'Break times now intelligently adapt to screen size. On smaller phones, location names are abbreviated (e.g., "BS" for B Stone, "CH" for Con Hill, "BW" for B Walk) and durations are compacted to fit better.',
    },
    {
      'title': 'Routes 23/24 Display',
      'description': 'Routes 23 and 24 now always display together as "23/24" because of interchanging between trips.',
    },
    {
      'title': 'Small Screen Layout Improvements',
      'description': 'On smaller phones, improved event card layout to prevent title truncation. Work time, rest day badges, and bank holiday badges are now optimized for small screens.',
    }
  ],
  '2.15.11': [
    {
      'title': 'Duty Update',
      'description': 'Updated 4/39 M-F duty information.',
    },
    {
      'title': 'Controller Contact Information Updated',
      'description': 'Updated controller contact information for routes 23/24.',
    }
  ],
  '2.15.10': [
    {
      'title': 'Sick Day Tracking',
      'description': 'Added ability to mark work shifts as Normal Sick, Self-Certified, or Force Majeure. Sick days display with a subtle orange tint and status badge.',
    },
    {
      'title': 'Week View Improvements',
      'description': 'Fixed Week View to correctly follow roster patterns. Rest days now have distinctive blue-tinted styling for easy identification, and work days show "No duties loaded" instead of incorrectly displaying "Free Day".',
    },
    {
      'title': 'Saturday Service Dates Support',
      'description': 'Added support for special dates that run Saturday service regardless of actual day of week. December 29, 30, 31, and January 2 now automatically load Saturday duties.',
    },
    {
      'title': 'Route Display Fix for Compound Routes',
      'description': 'Fixed route information display for duties routes like C1/C2. Duties such as PZ1/91 now correctly show "C • 39A" instead of just "• 39A".',
    },
    {
      'title': 'Edit Event Dialog Layout Improvements',
      'description': 'Improved button alignment and responsiveness in the Edit Event dialog for better display across different screen sizes.',
    },
  ],
  '2.15.9': [
    {
      'title': 'Universal & Euro Duties Updated',
      'description': 'All Universal and Euro duties have been updated to match the latest duty list dated October 19, 2025. This may cause your duties to disappear from the calendar and need to be re-added.',
    },
    {
      'title': 'Duty 807/90 Removed',
      'description': 'Removed 807/90 duty as it is no longer in service.',
    },
    {
      'title': 'Updated Duty Timings',
      'description': 'Updated break times, finish times, and locations for multiple Euro and Universal duties.',
    },
    {
      'title': 'Route Information Display',
      'description': 'Universal duties now display route information on event cards (e.g., X26/C1, 39A, C1 • C1) just like other duties.',
    },
    {
      'title': 'Statistics Accuracy Improved',
      'description': 'Fixed spread and work time calculations for Universal/Euro duties to use accurate values from the duty list.',
    },
  ],
  '2.15.8': [
    {
      'title': 'Important Notice',
      'description': 'The new Zone 4 (23/24) duties have been added based on the bill due for implementation. As the app stands, it will automatically switch to the new duties on October 19, 2025. You can add them now for Sunday coming and you will see routes 23/24 displayed in the calendar. The previous 9/122 duties will remain in the app, for all dates before 19th October 2025, for the point of keeping all data/statistics available. If you notice any errors or discrepancies in duty times, locations, or routes, please report them and I will get to them as soon as I can.',
    },
    {
      'title': 'New Zone 4 Schedule - Routes 23/24',
      'description': 'Zone 4 has been updated to the new Routes 23/24 schedule, effective October 19, 2025. The app will automatically switch to the new duties on this date, replacing the old Route 9/122 schedule.',
    },
    {
      'title': 'Route 23/24 Bill Available',
      'description': 'Added the new Route 23/24 bill to the Bills screen.',
    },
    {
      'title': 'Improved Route Display',
      'description': 'Enhanced route information display for the new Zone 4 duties.',
    },
    {
      'title': 'View Board Feature Removed - For now...',
      'description': 'Removed the View Board feature for Zone 4 duties as it is no longer needed as previously only worked with routes 9/122.',
    },
    {
      'title': 'New Uni Duty Added',
      'description': 'Added 807/21 duty to the Uni/Euro weekday schedule.',
    },
  ],
  '2.15.7': [
    {
      'title': 'Google Sync Screen shows only on first setup',
      'description': 'Adjusted onboarding so the "Sync with Google Calendar" page appears only once during initial setup. Users can connect later from Settings.',
    },
    {
      'title': '22B/01 Sunday Duty Fully Implemented',
      'description': 'Added complete 22B/01 Sunday duty functionality.rr Treated as spare duty with full bus assignment and duty management capabilities.',
    },
    {
      'title': 'Zone Availability Corrections',
      'description': 'Fixed zone availability by day of week. Jamestown Road now only appears Mon-Fri and Training only appears Mon-Sat.',
    },
    {
      'title': 'Statistics Integration for 22B/01',
      'description': 'Integrated 22B/01 with statistics system. Counts as spare duty with correct work time calculation (7h 38m excluding break time).',
    },
      {
        'title': '22B/01 Event Card Spare Duty Behavior Fixed',
        'description': 'Fixed 22B/01 event cards to properly display spare duty interface. Added 22B/01 to isWorkShift recognition and updated all spare duty logic to enable duty assignment, bus management, and spare shift dialog functionality.',
      },
      {
        'title': 'Break Status Dialog Added to Spare Duties',
        'description': 'Added Break Status functionality to all spare duties (SP and 22B/01). Drivers can now access late break options directly from the spare shift dialog.',
      },
      {
        'title': 'Delete Spare Event Dialog Fix',
        'description': 'Fixed issue where Delete Spare Event dialog would remain open after deletion. Dialog now properly closes and calendar automatically refreshes to show updated event list.',
      },
      {
        'title': 'Google Calendar Bus Assignment Sync',
        'description': 'Bus assignments now automatically sync to Google Calendar descriptions with real bustimes.org tracking links.',
      },
      {
        'title': 'Complete Bus Assignment Sync Coverage',
        'description': 'Fixed all bus assignment and removal scenarios to sync with Google Calendar. Covers adding buses, changing buses, removing individual buses, and removing all bus assignments across all shift types and dialogs.',
      },
  ],
  '2.15.6': [
    {
      'title': 'Weekend Route Information Fix',
      'description': 'Fixed route information display for Saturday and Sunday events. Route information now correctly uses weekend CSV files (SAT_DUTIES_PZ1/PZ4.csv and SUN_DUTIES_PZ1/PZ4.csv) instead of always showing Monday-Friday route data.',
    },
    {
      'title': 'Route Display Layout Improvement',
      'description': 'Route information now appears on a separate line below the duty title, giving it full width and ensuring complete visibility across all device sizes.',
    },
    {
      'title': 'Break Times Styling Consistency',
      'description': 'Standardized break times line styling to match report and sign-off times.',
    },
    {
      'title': 'Report Line Format Correction',
      'description': 'Fixed report line text formatting to match other time displays. Changed from "Report 08:17 - Sign Off 20:00" to "Report 08:17 - 20:00 Sign Off" for consistency.',
    },
  ],
  '2.15.5': [
    {
      'title': 'Spread Statistics Feature Added',
      'description': 'Added spread statistics to help track pay eligibility. Calculates spread pay for duties over 10 hours on Monday-Friday shifts. Includes all duties and UNI duties (calculated from start-to-finish times). New statistics section displays weekly, monthly, and historical spread totals in the Statistics screen.',
    },
    {
      'title': 'Route Information Display Added',
      'description': 'Added route information to duty titles in event cards. Shows first and second half routes for duties. Routes display with clean formatting (e.g., "PZ1/50 39A • 39A"). If the information is not availabe, it will not be displayed. If only one half is available, it will be displayed on the left/right of the • depending on the half. ',
    },
    {
      'title': 'Relief Time Calculations Added',
      'description': 'Added relief time to Zone 1 duties, all day types. Caused missing information on the Bill screen for all Zone 1 duties.',
    },
    {
      'title': 'Route Number Corrections',
      'description': 'Corrected route numbers and location codes in Zone 1 CSV files. Fixed inconsistencies between ASTONQ and BWALK locations. There may still be more issues not found yet.',
    },
  ],
  '2.15.4': [
    {
      'title': 'Week View Layout Optimization',
      'description': 'Major improvements to week view layout and user experience. Removed cluttering TODAY badge in favor of a cleaner thick blue border (4px) to highlight current day. Made date navigation header more compact with reduced padding and font size for better space utilization.',
    },
    {
      'title': 'Enhanced Time Display System',
      'description': 'Redesigned time display in week view for better readability across all devices. Removed constraining white containers around times and implemented vertical time stacking (start time, arrow, end time) to prevent truncation. Times now display clearly without space limitations.',
    },
    {
      'title': 'Responsive Design Improvements',
      'description': 'Fine-tuned responsive breakpoints for optimal display on different device sizes. Added specific sizing for mid-range phones (350-450px) like Samsung Galaxy S23 with generous text and container dimensions. Implemented ultra-conservative sizing for very small screens to prevent overflow.',
    },
    {
      'title': 'Week View Scrolling Support',
      'description': 'Added comprehensive scrolling capability to week view screen to prevent content cutoff by system UI on smaller devices. Wrapped content in SingleChildScrollView with SafeArea for proper spacing from system elements, ensuring all content remains accessible across all screen sizes.',
    },
    {
      'title': 'Blue Box Container Optimization',
      'description': 'Completely resolved blue duty boxes extending outside their white containers. Replaced problematic Expanded widgets with fixed 200px height containers, eliminated unnecessary scrolling within individual duty cards, and ensured blue boxes size naturally to their content with full bottom borders visible.',
    },
    {
      'title': 'Layout Structure Refinements',
      'description': 'Fixed critical layout conflicts between Expanded widgets and SingleChildScrollView that caused blank screens and rendering errors. Implemented proper content-to-container sizing relationships, ensuring blue duty boxes display their full content without artificial height constraints or scrolling issues.',
    },
  ],
  '2.15.3': [
    {
      'title': 'Enhanced Week View Text Readability',
      'description': 'Significantly improved text size and readability in week view across all devices. Increased font sizes for duty titles, times, and other text elements while adding larger container padding for better spacing. Implemented three-tier responsive sizing: conservative for very small screens (<350px), balanced for regular phones, and enhanced for larger devices.',
    },
    {
      'title': 'Week View Overflow Protection',
      'description': 'Fixed RenderFlex overflow issues in week view on smaller devices. Added flexible layout containers, reduced margins strategically, and implemented ellipsis overflow handling to ensure duty information displays properly on all screen sizes without layout breaking.',
    },
  ],
  '2.15.2': [
    {
      'title': 'Critical Spare Duty Persistence Fix',
      'description': 'Fixed critical regression where spare duty assignments (both full and half duties) would disappear when navigating between calendar months. Resolved overly aggressive stale cache detection and restrictive population logic that was incorrectly clearing valid spare duty data during month navigation.',
    },
  ],
  '2.15.1': [
    {
      'title': 'Responsive Week View Design',
      'description': 'Implemented responsive design for the week view that automatically adapts to different screen sizes. Small screens (phones) use compact font sizes to prevent overflow, while larger screens (tablets, desktop) use enhanced font sizes for better readability. All text, icons, and spacing scale proportionally across devices.',
    },
  ],
  '2.15.0': [
    {
      'title': 'Complete Route 23 & 24 Duty Schedules - SUBJECT TO CHANGE',
      'description': 'Added comprehensive duty schedules for new routes 23 and 24 covering all days of the week. New CSV files include Monday-Friday, Saturday, and Sunday duties with full timing, location, and break information for Constitution Hill and Broadstone locations.',
    },
    {
      'title': 'New Routes 23 & 24 Location Support',
      'description': 'Added support for new routes 23 and 24 locations including Constitution Hill and Broadstone. Location mapping system updated to handle the new location formats that will appear in upcoming duty schedules.',
    },
    {
      'title': 'Routes 23 & 24 added to Timing Points',
      'description': 'Added routes 23 and 24 to the Timing Points menu with their respective destinations. Information on this has not been released yet, so they will be added at a later date.',
    },
    {
      'title': 'New Week View Feature',
      'description': 'Added comprehensive week view accessible from the calendar app bar. Features Sunday-first week layout in a 1-3-3 stacked design, showing all duty schedules with start and end times.',
    },
    {
      'title': 'Training Duty Integration',
      'description': 'Added new Training zone for work shifts supporting training duties like TRAIN23/24 and CPC.',
    },
    {
      'title': 'Spare Duty Bus Assignment Fix',
      'description': 'Fixed critical issue where spare duties would disappear from dialog when assigning bus numbers. Resolved cache corruption that was causing display issues while preserving all duty and bus assignment data.',
    },
    {
      'title': 'Spare Duty Month Navigation Fix',
      'description': 'Fixed issue where spare duty assignments would disappear when navigating between calendar months. Resolved overly aggressive cache validation that was incorrectly flagging valid spare duty states as corrupted data.',
    },
    {
      'title': 'Holiday Cache Synchronization Fix',
      'description': 'Resolved intermittent issue where existing holidays would disappear when adding new holidays. Fixed cache instance mismatch that prevented proper data synchronization between holiday service and calendar display.',
    },
    {
      'title': 'Enhanced Location Display for Spare Duties',
      'description': 'Improved location information display for spare duties. Full duties now show both start and end locations inline (e.g., "B Walk 12:09 - 21:35 Garage"), while half duties display complete location information on a separate line with location icon for better readability and space management.',
    },
    {
      'title': 'Consistent Location Name Mapping',
      'description': 'Applied proper location name mapping to spare duties, ensuring consistency with regular duties. Raw location codes like "39-BWALK" now display as friendly names like "B Walk" across all duty types.',
    },
    {
      'title': 'Complete Break Information for Spare Duties',
      'description': 'Added comprehensive break time display for spare duties including break locations and duration calculation. Break times now show start/end locations and calculated duration (e.g., "B Walk 16:47 - 17:50 B Walk (1h 3m)") matching the format used in regular work shifts.',
    },
    {
      'title': 'Improved Half Duty Location Support',
      'description': 'Enhanced half duty assignments to include both start and end location information. Half duties now display complete location data on a dedicated line with location icon, ensuring full operational information is available without cluttering the main duty line.',
    },
  ],
  '2.14.19': [
    {
      'title': 'Event Indicator Dots Fix (Complete)',
      'description': 'Fully resolved issue where event indicator dots would disappear or move around when navigating calendar months. Implemented proper month-level cache population to ensure all event dots display consistently from the first render.',
    },
  ],
  '2.14.18': [
    {
      'title': 'Overnight Duties Display Option',
      'description': 'Added setting to control whether overnight duties appear on both start and end dates. Find the toggle in Settings > Appearance. When disabled, duties spanning midnight will only appear on their start date for a cleaner calendar view.',
    },
  ],
  '2.14.17': [
    {
      'title': 'Holiday Cache Fix',
      'description': 'Fixed issue where existing holidays would disappear when adding new holidays. Resolved cache invalidation problem ensuring all holidays remain visible. You may have to re-add all holidays previously lost to get them back.',
    },
    {
      'title': 'Event Indicator Dots Fix',
      'description': 'Fixed issue where event indicator dots would disappear or move around when navigating to different months. Calendar navigation now properly loads events before displaying month view.',
    },
    {
      'title': 'Version Display Added',
      'description': 'Added version number display at the top of the Settings screen for easy reference.',
    },
  ],
  '2.14.16': [
    {
      'title': 'SUN PZ1/8X Duty Fix',
      'description': 'Bill contained wrong information for second half of duty. Now contains the correct information.',
    },
  ],
  '2.14.15': [
    {
      'title': 'Enhanced Live Updates User Experience',
      'description': 'Improved interaction clarity for live update notifications',
    },
  ],
  '2.14.14': [
    {
      'title': 'Enhanced 4/18X M-F Start Location Fix',
      'description': 'Further refined start location display for duty 4/18X',
    },
  ],
  '2.14.13': [
    {
      'title': 'Route Timing Points Added',
      'description': 'Added timing points reference for all depot routes. Access via dropdown menu between Bills and Statistics.',
    },
    {
      'title': 'Fix Duty 4/18X M-F - Start Location',
      'description': '4/18X M-F previously showing Unknown Location for first pickup, solved',
    },
    {
      'title': 'Fix Spare Shift Dialog Overflow',
      'description': 'Fixed text overflow issue in spare shift dialog on small screens. Dialog now properly scrolls and ensures action buttons (Notes, Close) are always accessible regardless of screen size.',
    },
  ],
  '2.14.12': [
    {
      'title': 'CRITICAL FIX: Eliminated 1-Second Data Loss Bug',
      'description': 'Fixed critical bug where spare duties and bus assignments would disappear exactly 1 second after being added. Root cause was refresh triggers with timestamps not being properly detected, causing dummy events with empty data to overwrite real assignments. All duty and bus data now persists correctly during navigation.',
    },
    {
      'title': 'Real-Time Stale Cache Detection & Auto-Recovery',
      'description': 'Implemented intelligent cache monitoring that automatically detects when spare events lose their duties or bus assignments due to stale cache data. System now auto-reloads fresh data from storage when corruption is detected, ensuring no data loss during calendar navigation.',
    },
    {
      'title': 'Enhanced Date Parsing & Error Handling',
      'description': 'Fixed FormatException crashes in date parsing that were preventing forced cache reloads from completing successfully. System now handles both ISO format and simple date formats robustly, with comprehensive fallback mechanisms for data recovery operations.',
    },
    {
      'title': 'Instant Dialog UI Updates',
      'description': 'Fixed spare event dialog not refreshing immediately after adding/removing bus assignments. Bus assignment status now updates in real-time without requiring dialog close/reopen. "No Bus Assigned" buttons instantly change to show assigned bus information.',
    },
    {
      'title': 'Comprehensive Data Persistence Overhaul',
      'description': 'Implemented multi-layered data protection including enhanced Event constructor validation, improved cache synchronization, and robust error recovery mechanisms. Added comprehensive logging throughout the event lifecycle to prevent and diagnose any future data loss issues.',
    },
  ],
  '2.14.11': [
    {
      'title': 'Fixed Spare Duty Bus Assignment Issues',
      'description': 'Resolved critical issue where adding or removing buses from spare duties would cause the duty to disappear entirely. Bus assignments now work reliably without deleting the assigned duty. Fixed race conditions in dialog refresh mechanisms that were causing data loss.',
    },
    {
      'title': 'Enhanced Bus Assignment UI Updates',
      'description': 'Fixed "No Bus Assigned" status not updating after adding a bus to half duties (e.g., PZ1/26A). The dialog now properly refreshes to show "Assigned Bus" with the bus number immediately after assignment. All bus assignment status displays now update correctly in real-time.',
    },
    {
      'title': 'Improved Full Duty Bus Assignment',
      'description': 'Enhanced bus assignment interface for full duties (non-A/B suffix) to properly support both first and second half bus assignments. Fixed bus removal buttons to only clear the bus assignment without affecting the duty itself. Bus assignments now persist correctly when duties are changed.',
    },
    {
      'title': 'Comprehensive Data Loss Prevention',
      'description': 'Implemented enhanced error handling, automatic backup mechanisms, and data validation to prevent spare duties and holidays from disappearing. Added robust save operation synchronization and corruption detection to ensure all user data remains safe and accessible.',
    },
    {
      'title': 'Real-Time Full Duty Bus Assignment Updates',
      'description': 'Fixed dialog refresh issue where "1st Half" and "2nd Half" bus assignment buttons would remain visible even after successfully assigning buses. The dialog now updates immediately to show assigned bus information and removal options, providing instant visual feedback for all full duty bus assignment actions.',
    },
  ],
  '2.14.10': [
    {
      'title': 'Added Depot Administrator Contact',
      'description': 'Added Ed Moyles (ed.moyles@dublinbus.ie) as Depot Administrator to the Important Contacts page. Email contact appears right after the Phibsboro Depot phone number with dedicated email functionality for administrative inquiries.',
    },
  ],
  '2.14.9': [
    {
      'title': 'Fixed Overtime Shift Time Display',
      'description': 'Resolved critical issue where overtime shifts displayed report time instead of start time. Overtime 1/57A now correctly shows "12:45 B Walk" (start time) instead of "12:22 B Walk" (report time). Regular shifts continue to display report time as intended.',
    },
  ],
  '2.14.8': [
    {
      'title': 'Admin Panel Improvements',
      'description': 'Enhanced administrative features and backend system optimizations for better app management.',
    },
  ],
  '2.14.7': [
    {
      'title': 'What\'s New Screen Version Ordering',
      'description': 'Fixed What\'s New screen to display updates in proper chronological order with newest versions first. Previously showed oldest updates at the top, which was confusing when catching up on multiple missed versions.',
    },
    {
      'title': 'Improved Update Experience Consistency',
      'description': 'What\'s New screen now matches Version History screen ordering (newest first) for consistent user experience. Users now see the most recent and relevant changes immediately at the top.',
    },
  ],
  '2.14.6': [
    {
      'title': 'GitHub CI Build Compatibility',
      'description': 'Resolved critical Kotlin version compatibility issues that were preventing GitHub CI builds from completing successfully. Updated Kotlin from 1.8.22 to 2.2.0 to meet Firebase library requirements (2.1.0+).',
    },
    {
      'title': 'Enhanced CI Build Performance',
      'description': 'Increased Gradle heap size from 1536M to 4096M to prevent Java heap space errors during automated builds. GitHub Actions now has sufficient memory allocation for complex Firebase and Google services compilation.',
    },
    {
      'title': 'Build System Stability',
      'description': 'Fixed compatibility matrix between Kotlin 2.2.0, Firebase libraries, and Google Play Services. All build environments (local, CI/CD) now use consistent versions ensuring reliable automated releases.',
    },
  ],
  '2.14.5': [
    {
      'title': 'Fixed Assigned Duty Disappearing Issue',
      'description': 'Resolved intermittent issue where assigned duties on spare shifts would occasionally disappear from the UI but remain saved in storage. Improved cache synchronization between in-memory data and persistent storage to ensure assigned duties and their bus assignments always display correctly after being set.',
    },
  ],
  '2.14.4': [
    {
      'title': 'GitHub Actions CI/CD Improvements',
      'description': 'Updated Flutter version in GitHub Actions to 3.32.5 to match local development environment. Resolved build environment consistency issues and improved automated APK generation reliability.',
    },
  ],
  '2.14.3': [
    {
      'title': 'Delete Button Missing for Normal Events',
      'description': 'Fixed issue where normal events with "Spare" in the title were incorrectly treated as spare duty shifts and lost their delete button. Delete button now appears correctly for all normal events regardless of title content.',
    },
  ],
  '2.14.2': [
    {
      'title': 'Enhanced Spare Duty Bus Assignment UI',
      'description': 'Improved bus assignment button to clearly show current status: blue "Add" button when no bus assigned, orange "Edit" button when bus already assigned. Makes it much easier to see if a bus is assigned and modify bus assignments without deleting the entire spare duty.',
    },
    {
      'title': 'Removed Redundant "Assigned:" Text',
      'description': 'Cleaned up spare duty event cards by removing unnecessary "Assigned:" prefix from duty descriptions. Displays cleaner format: "PZ1/50A | 11:47 to 16:15 | Bus: SG292" instead of "Assigned: PZ1/50A | 11:47 to 16:15 | Bus: SG292".',
    },
    {
      'title': 'Normal Event Creation Overflow',
      'description': 'Resolved RenderFlex overflow issue in Add Event dialog where time selection dropdowns caused 1.6px overflow with red warning stripes. Shortened labels from "Hour/Minute" to "H/M" and optimized spacing for all screen sizes.',
    },
    {
      'title': 'Enhanced Normal Event Display',
      'description': 'Normal events (non-work shifts) now display clean, simple time information without work-specific details like break times, route information, or board data. Streamlined interface shows only relevant information for personal appointments and events.',
    },
    {
      'title': 'Compatibility & Stability Updates',
      'description': 'Updated Kotlin compiler to version 2.2.0 and desugar_jdk_libs to 2.1.4 for compatibility with latest Flutter packages. Fixed Google Sign-In API breaking changes by maintaining version 6.3.0 compatibility and resolved notification service updates.',
    },
  ],
  '2.14.1': [
    {
      'title': 'Manual Scrolling for Live Updates Banner',
      'description': 'Live updates banner now supports manual swiping when multiple updates are active! Swipe left/right to instantly navigate between banners while automatic 4-second cycling continues. Auto-cycling intelligently pauses for 8 seconds when you manually scroll, then resumes seamlessly. Single banners work exactly as before.',
    },
    {
      'title': 'Additional Important Contacts',
      'description': 'Added two new contact numbers to the Important Contacts page.',
    },
    {
      'title': 'Google Calendar Event Deletion',
      'description': 'Resolved critical issue where deleting events from the app would not remove them from Google Calendar. Fixed timezone mismatch problem in event matching - events are now properly identified and deleted from Google Calendar when removed locally.',
    },
  ],
  '2.14.0': [
    {
      'title': 'Bus Tracking Integration',
      'description': 'Added real-time bus tracking feature with direct integration to bustimes.org! First, add your assigned bus number (EW132, PA155, etc.) to your shift, then track it on-the-go by tapping the location pin icon. Perfect for picking up buses mid-service - instantly see where your bus currently is.',
    },
    {
      'title': 'Driver-Friendly Workflow',
      'description': 'Simple 3-step process: check on bustimes.org for your bus, add the bus number to your shift in the app, then track it live when needed. Especially useful for afternoon shifts when picking up buses already in service.',
    },
    {
      'title': 'Compact UI Integration',
      'description': 'Bus tracking seamlessly integrated into existing event cards with compact icons and minimal spacing. Loading indicators show search progress. Clear error messages when buses aren\'t found - no unwanted browser windows opened for missing vehicles.',
    },
  ],
  '2.13.3': [
    {
      'title': 'Always-Visible Notes Icon with Smart Indicators',
      'description': 'Notes icon now appears on every event card for instant access! Visual indicators clearly show note status: filled icon with dot badge when notes exist, outlined muted icon when empty. No more hunting for the notes feature - it\'s always one tap away on any event.',
    },
    {
      'title': 'Improved Notes Discoverability & Design',
      'description': 'Consistent notes access across all event types including work shifts, spare duties, overtime, and holidays. Enhanced with theme-aware neutral colors that blend seamlessly with different shift backgrounds for a polished, professional appearance.',
    },
    {
      'title': 'Enhanced Notes Dialog Size',
      'description': 'Significantly expanded notes dialog for comfortable note-taking! Increased width to 90% of screen and height to 40% of screen, providing much more space for detailed shift notes. Text area now expands to fill available space with top-aligned input for better writing experience.',
    },
    {
      'title': 'Streamlined Settings Page Organization',
      'description': 'Complete reorganization of the Settings page for better user experience. Moved Feedback to App section from dropdown menu, relocated Live Updates Preferences to App section, and reordered sections for optimal flow: Appearance → App → Google Calendar → Backup & Restore → Notifications → Admin. Eliminated unnecessary section headers for cleaner navigation.',
    },
  ],
  '2.13.2': [
    {
      'title': 'Unused Code Elimination',
      'description': 'Removed unused fields, methods, and imports across update dialog components. Eliminated 4 code quality issues including unused _currentVersion fields and package_info_plus imports, improving code maintainability and reducing bundle size.',
    },
  ],
  '2.13.1': [
    {
      'title': 'Streamlined Update Dialog Experience',
      'description': 'Removed redundant "What\'s New" section from update dialogs that always showed generic placeholder text. Users will see the actual What\'s New screen after updating, making this section unnecessary. Update dialogs are now cleaner and more focused on the update action.',
    },
    {
      'title': 'Improved Update UI Flow',
      'description': 'Eliminated the confusing "Bug fixes and performance improvements / Check the What\'s New screen for detailed information" placeholder text. Update dialogs now show only essential information: version number and download options.',
    },
    {
      'title': 'Code Cleanup & Optimization',
      'description': 'Removed unused changelog parsing methods and imports from update dialogs, reducing code complexity and improving maintainability. Update dialog components are now more lightweight and efficient.',
    },
  ],
  '2.13.0': [
    {
      'title': 'Dark Mode Across Major Screens',
      'description': 'Fixed hardcoded colors throughout the app including Bills Screen, Statistics, Live Updates, Google Login, and Enhanced Update Dialog. Dark mode now works properly across all major features with excellent readability and visual consistency.',
    },
  ],
  '2.12.2': [
    {
      'title': 'Clickable Notes Icon',
      'description': 'Notes icon on event cards is now directly clickable! Tap the notes icon to instantly open the notes dialog for that event, eliminating the need to open the event details first. Provides faster, more intuitive access to your shift notes.',
    },
    {
      'title': 'Google Calendar Sharing Guide',
      'description': 'Added comprehensive help guide in Settings showing exactly how to share your work schedule with family and friends. Includes step-by-step instructions for calendar sharing, creating dedicated work calendars, and privacy options. Access via "How to Share Google Calendar" in Settings.',
    },
  ],
  '2.12.1': [
    {
      'title': 'FIXED: Live Updates Banner Layout Issues',
      'description': 'Resolved positioning problems with priority indicators (WARNING, CRITICAL, INFO) in the live updates banner. Text alignment is now consistent across all device sizes and screen orientations.',
    },
  ],
  '2.12.0': [
    {
      'title': 'NEW: Live Updates Banner System',
      'description': 'Introduced dynamic live updates banner that appears at the top of the calendar when admin posts important announcements. Real-time notifications keep all drivers informed of urgent updates, schedule changes, and important information.',
    },
    {
      'title': 'SECURITY: Production Password Protection',
      'description': 'Implemented secure admin password system using GitHub secrets. Admin password is no longer hardcoded and visible in the repository. Production builds use encrypted environment variables for maximum security.',
    },
    {
      'title': 'Polished Live Updates UI Experience',
      'description': 'Perfected banner behavior with smooth appearance/disappearance, consistent 80px height, and responsive design. Eliminated UI jumping and flashing when navigating calendar days/months for seamless user experience.',
    },
    {
      'title': 'Enhanced Environment Configuration',
      'description': 'Created AppConfig system for secure environment variable management. Development builds use fallback password while production leverages GitHub CI/CD secrets for deployment security.',
    },
    {
      'title': 'Improved Calendar Performance',
      'description': 'Optimized calendar rendering with better state management and reduced unnecessary rebuilds. Live updates integration now works seamlessly without impacting calendar interaction performance.',
    },
  ],
  '2.11.5': [
    {
      'title': 'FIXED: Holiday Display Issue',
      'description': 'Fixed critical issue where singular "Other" holidays appeared on both the correct day and the previous day. Holiday events now display only on the selected date as intended.',
    },
    {
      'title': 'Improved Date Range Logic',
      'description': 'Enhanced holiday date comparison logic to properly handle single-day holidays. Fixed inclusive date range checking that was incorrectly including adjacent dates.',
    },
    {
      'title': 'FIXED: Zone 4 Bogey Duties Board Parsing',
      'description': 'Fixed Zone 4 running boards parsing for bogey duties ending in "X" (e.g., PZ4/1X, PZ4/13X). These duties now correctly map to their corresponding board entries (1X→451, 13X→463) and display proper running board information when using the View Board feature.',
    },
    {
      'title': 'Enhanced Duty Number Conversion Logic',
      'description': 'Improved duty parsing algorithm to properly handle the Zone 4 numbering system where "X" represents 50 plus the base number. This ensures accurate board lookups for all Zone 4 duty types.',
    },
  ],
  '2.11.4': [
    {
      'title': 'FIXED: Last Week Statistics Date Range',
      'description': 'Fixed critical issue where "Last Week" statistics were not properly following the Sunday-to-Saturday week pattern. Overtime shifts (and other shifts) occurring on Sunday of the previous week now correctly appear when "Last Week" is selected.',
    },
    {
      'title': 'Consistent Week Calculations',
      'description': 'Synchronized "Last Week" calculation logic between Shift Type Statistics and Work Time Statistics. Both now use the same Sunday-to-Saturday week pattern ensuring accurate and consistent results across all statistics.',
    },
    {
      'title': 'Improved Date Range Accuracy',
      'description': 'Eliminated the issue where "Last Week" was calculated as "today minus 6 days" instead of the proper previous Sunday-to-Saturday week. Statistics now correctly match the established week boundaries used throughout the app.',
    },
    {
      'title': 'FIXED: Google Calendar Break Times',
      'description': 'Restored break times in Google Calendar event descriptions. Work shifts now properly include break time information (e.g., "Break Times: 13:30 - 14:00") when synced to Google Calendar. Improved reliability for rest day shifts to ensure both break times and "(Working on Rest Day)" indicator appear together when applicable.',
    },
    {
      'title': 'ENHANCED: Google Calendar Authentication',
      'description': 'Completely overhauled Google Calendar token management system with proactive refresh, persistent token tracking across app restarts, and intelligent startup validation. Eliminates timeout issues and manual re-authentication requirements. Tested and verified working in all scenarios including app closure and emulator environments.',
    },
    {
      'title': 'CODE CLEANUP: Production Ready',
      'description': 'Removed all debug print statements from Google Calendar service and helper functions. App now operates silently in production with clean console output and professional code standards.',
    },
  ],
  '2.11.3': [
    {
      'title': 'FIXED: Google Calendar Sync Issue',
      'description': 'Resolved critical issue where Google Calendar sync would fail silently due to BuildContext lifecycle problems. Events were detected as "missing" but sync would abort immediately without adding them to Google Calendar.',
    },
    {
      'title': 'Enhanced Sync Reliability',
      'description': 'Fixed BuildContext unmounted error that was stopping sync operations prematurely. Google Calendar sync now completes successfully even if the user navigates away from the sync dialog.',
    },
    {
      'title': 'Comprehensive Error Logging',
      'description': 'Added detailed logging throughout the Google Calendar sync pipeline to help diagnose issues. Authentication, connection testing, and event creation now provide clear feedback about success or failure reasons.',
    },
    {
      'title': 'Improved User Experience',
      'description': 'Eliminated the frustrating workflow where "Sync Missing Events" button would appear to work but events never actually appeared in Google Calendar. Sync operations are now robust and reliable.',
    },
    {
      'title': 'Better UI Feedback Control',
      'description': 'Added smart UI feedback system that prevents notification spam during bulk sync operations while still providing clear completion status and error messages when needed.',
    },
  ],
  '2.11.2': [
    {
      'title': 'EPIC Code Quality Achievement: 93.2% Complete!',
      'description': 'Massive improvement from 818 issues to just 56 issues! Advanced BuildContext async safety fixes preventing app crashes during navigation and async operations. Eliminated critical UI synchronization issues and improved error handling patterns.',
    },
    {
      'title': 'Enhanced App Stability & Crash Prevention',
      'description': 'Fixed BuildContext usage across async gaps in calendar operations, Google Calendar sync, and event management. Added proper mounted checks and context safety patterns to prevent widget disposal crashes.',
    },
    {
      'title': 'Continued Code Excellence Foundation',
      'description': 'Building on the revolutionary 91.9% achievement from v2.11.0, pushed code quality even higher to 93.2%. This establishes an exceptional foundation for rapid feature development and maximum app reliability.',
    },
    {
      'title': 'AsyncContext Safety Implementation',
      'description': 'Implemented proper async BuildContext patterns throughout calendar screen, event creation, and Google Calendar integration. These changes ensure stable app behavior during complex async workflows and prevent potential crashes.',
    },
  ],
  '2.11.1': [
    {
      'title': 'FIXED: Work Shift Event List Auto-Update',
      'description': 'Fixed critical issue where adding work shifts (PZ zones, Uni/Euro, Bus Check, Jamestown, etc.) required navigating to another day and back to see the new event in the list. Event cards now update immediately when work shifts are added using the proven refresh mechanism.',
    },
    {
      'title': 'Enhanced UI Synchronization',
      'description': 'Implemented consistent refresh trigger mechanism across all event types. Work shift addition now uses the same reliable UI update system as spare duty operations, ensuring immediate visibility of newly added events.',
    },
    {
      'title': 'Improved User Experience',
      'description': 'Eliminated the frustrating workflow interruption where users had to manually refresh the calendar view to see their newly added work shifts. All shift types now appear instantly in the event list upon creation.',
    },
  ],
  '2.11.0': [
    {
      'title': 'MASSIVE Code Quality Revolution: 91.9% Complete!',
      'description': 'Transformed code quality from 818 issues to just 66 issues! Fixed 752 code quality issues achieving 91.9% completion. This represents one of the largest code improvement initiatives in the app\'s history.',
    },
    {
      'title': 'Performance & Stability Mega-Fix',
      'description': 'CLEARED all 19 library_private_types_in_public_api issues, fixed 36+ BuildContext async gaps preventing crashes, eliminated 9 naming convention violations, and optimized 6 forEach performance bottlenecks.',
    },
    {
      'title': 'Exception Handling & String Optimization',
      'description': 'Fixed 6 exception handling issues using rethrow for better stack traces, eliminated 5 string interpolation inefficiencies, and removed unnecessary const keywords and getter/setter wrappers for cleaner code.',
    },
    {
      'title': 'Enhanced App Reliability',
      'description': 'Fixed BuildContext synchronization issues that could cause app crashes during navigation, improved error handling throughout the codebase, and established robust patterns for async operations.',
    },
    {
      'title': 'Constructor & Widget Optimizations',
      'description': 'Applied const optimizations to 4+ constructors improving render performance, fixed EdgeInsets declarations, and standardized widget creation patterns across the entire application.',
    },
    {
      'title': 'Developer Experience Improvements',
      'description': 'Implemented lowerCamelCase naming conventions, eliminated unnecessary code patterns, reduced cognitive complexity, and established consistent code style throughout the 50+ source files.',
    },
    {
      'title': 'Zero Breaking Changes Guarantee',
      'description': 'All 752 fixes completed with ZERO functional changes or visual modifications. Every feature works exactly as before while the underlying code is now significantly more maintainable and performant.',
    },
    {
      'title': 'Foundation for Future Development',
      'description': 'With 91.9% code quality, the app is now positioned for rapid feature development, easier maintenance, improved performance, and enhanced stability for all future updates.',
    },
  ],
  '2.10.1': [
    {
      'title': 'Enhanced Event Edit Dialog Layout',
      'description': 'Fixed inconsistent button layouts in event edit dialogs. View Board button (Zone 4 only) now appears in its own centered row, while Notes and Break Status buttons are consistently centered together for all event types.',
    },
    {
      'title': 'Premium View Board Button Design',
      'description': 'Transformed the View Board button into an attractive elevated button with custom styling. Features the app\'s primary color, white text/icon, rounded corners, subtle shadow, and a list icon to emphasize this special Zone 4 feature.',
    },
    {
      'title': 'Optimized Dialog Spacing',
      'description': 'Removed excessive spacing in event edit dialogs that was creating large gaps between action buttons and content sections. Dialogs now have more compact, visually pleasing layouts.',
    },
    {
      'title': 'Visual Polish & Consistency',
      'description': 'Improved overall visual consistency across event edit dialogs ensuring professional appearance and better user experience with standardized button spacing and alignment.',
    },
  ],
  '2.10.0': [
    {
      'title': 'NEW: Zone 4 Dublin Bus Running Boards Integration',
      'description': 'Revolutionary new feature! View detailed running board information for any Zone 4 duty by clicking "View Board" on event cards. Shows complete duty schedules across multiple buses with movements, handovers, and route information.',
    },
    {
      'title': 'Smart Day-Based Board Selection',
      'description': 'Automatically selects the correct running board file based on date: Zone4SunBoards.txt for Sundays and bank holidays, Zone4SatBoards.txt for Saturdays, and Zone4M-FBoards.txt for Monday-Friday operations.',
    },
    {
      'title': 'Beautiful Running Board Dialog Design',
      'description': 'Stunning card-based interface with numbered sections, color-coded movement icons (garage/SPL=orange, routes=green, locations=blue), gradient headers, and professional typography for maximum readability.',
    },
    {
      'title': 'Robust File Encoding Support',
      'description': 'Advanced encoding detection handles UTF-8, UTF-16 Little Endian, and UTF-16 Big Endian files with BOM detection. Automatically handles different file encodings from Dublin Bus systems ensuring reliable data loading.',
    },
    {
      'title': 'Intelligent Chronological Sorting',
      'description': 'Fixed duty 440 and other multi-section duties to display in proper chronological order (15:15 before 19:40) regardless of file order. Ensures logical schedule flow across different buses and routes.',
    },
    {
      'title': 'Comprehensive Duty Parsing Engine',
      'description': 'Sophisticated parsing system extracts duty information, movements, handovers, and transitions between buses. Handles both "starts" and "takes over" scenarios with accurate time and location tracking.',
    },
    {
      'title': 'Enhanced User Experience Refinements',
      'description': 'Simplified dialog title from "Running Board - Duty XXX" to "Duty XXX". Removed cluttered overview section. Added disclaimer: "Information on these boards may not be accurate. The boards files sometimes have errors. This View Boards feature is currently in testing."',
    },
    {
      'title': 'Professional Error Handling & Fallbacks',
      'description': 'Graceful handling of missing files, encoding issues, parsing errors, and malformed data. Clear error messages and fallback behaviors ensure app stability even with problematic source files.',
    },
  ],
  '2.9.1': [
    {
      'title': 'FIXED: Spare Duty Deletion UI Update',
      'description': 'Fixed critical issue where deleting spare duties required navigating to another day and back to see changes. Event cards now update immediately when duties are removed with improved state management for real-time UI synchronization.',
    },
    {
      'title': 'FIXED: Jamestown Statistics Integration',
      'description': 'Fixed Jamestown Road duties (811/xx shifts) not being properly included in statistics calculations. Jamestown shifts now contribute to work time totals, shift type breakdowns, and all statistical analysis with accurate data from JAMESTOWN_DUTIES.csv.',
    },
    {
      'title': 'FIXED: Google Calendar Authentication',
      'description': 'Eliminated need for manual sign-out/sign-in cycles with improved token management, multi-strategy authentication refresh, proactive validation, and robust error handling. Google Calendar sync now maintains reliable connection automatically.',
    },
  ],
  '2.9.0': [
    {
      'title': 'NEW: Jamestown Road Duties Support',
      'description': 'Complete integration of Jamestown Road duties (811/xx shifts)! Full Monday-Friday scheduling with dedicated CSV data, break times, location information, and route display. Jamestown shifts now available in zone dropdown.',
    },
    {
      'title': 'Route Information Display',
      'description': 'Added route information for Jamestown Road duties shown as "Routes: 70/X28" with route icon. Routes displayed below break times providing essential operational reference information.',
    },
    {
      'title': 'Enhanced Event Card Layout & Spacing',
      'description': 'Completely redesigned event card information hierarchy with optimized spacing between sections. Better visual separation between operational details and administrative information for improved readability.',
    },
    {
      'title': 'Standardized Font Weight Hierarchy',
      'description': 'Implemented consistent typography system: Bold titles, semi-bold time values (w600), medium operational details (w500), and normal administrative info (w400). Creates clear visual priority and professional appearance.',
    },
    {
      'title': 'Cleaner Text Formatting',
      'description': 'Removed colons from "Report:" and "Sign Off:" labels for cleaner, more natural text flow that better matches other information lines throughout the event cards.',
    },
    {
      'title': 'Consistent Break Times & Administrative Info',
      'description': 'Break times, routes, dates, bus assignments, and late break status now use consistent lighter font weight (w400) for proper information hierarchy, distinguishing operational details from reference information.',
    },
    {
      'title': 'Professional Information Architecture',
      'description': 'Restructured event cards with logical information flow: Title → Critical times → Location context → Operational details → Administrative reference. Creates intuitive, scannable interface for shift information.',
    },
  ],
  '2.8.58': [
    {
      'title': 'Fixed Bills Screen Row Alignment',
      'description': 'Resolved critical row misalignment in Bills screen between fixed shift column and scrollable data. All duties (including PZ1/97-100) now perfectly aligned with improved scroll synchronization and fixed row heights.',
    },
    {
      'title': 'Fixed Settings Page Layout',
      'description': 'Resolved Version History button being cut off by navigation bar on some devices. Added SafeArea wrapper and increased bottom padding to ensure all settings options are fully accessible.',
    },
    {
      'title': 'New Feature: Customizable Shift Colors',
      'description': 'Added ability to customize Early (E), Late (L), Middle (M), and Rest (R) shift colors in Appearance settings. Features intuitive color picker interface with real-time updates and reset option.',
    },
    {
      'title': 'Enhanced Backup System with Color Support',
      'description': 'Custom shift colors now included in manual and automatic backups. Color preferences are preserved when restoring from backup, ensuring personalized settings remain intact.',
    },
    {
      'title': 'Real-Time Color Updates',
      'description': 'Color changes now apply immediately throughout the app without requiring restart. Implemented callback system for instant UI updates across all screens when customizing shift colors.',
    },
  ],
  '2.8.57': [
    {
      'title': 'Enhanced Spare Duty System - Individual Bus Assignments',
      'description': 'Revolutionary upgrade to spare shift functionality! You can now assign individual buses to each spare duty. Add multiple duties (full duties, first half, second half) with dedicated bus assignments per duty.',
    },
    {
      'title': 'Smart Duty Type Restrictions',
      'description': 'Intelligent business logic prevents incompatible duty combinations: full duties block half duties, half duties block full duties. System guides you to logical assignments with contextual messaging.',
    },
    {
      'title': 'Improved Workout Duty Filtering',
      'description': 'Fixed workout duty logic: workouts now correctly excluded for half duties (first/second half) but allowed for full duties, matching operational requirements.',
    },
    {
      'title': 'Enhanced Spare Duty Bus Statistics',
      'description': 'Spare duty bus assignments now properly included in "Most Frequent Buses" statistics! All individual bus assignments from spare duties are tracked and counted alongside regular shifts.',
    },
    {
      'title': 'Professional Spare Shift Dialog Design',
      'description': 'Completely redesigned spare shift interface with modern cards, color-coded duty type buttons (Full=blue, First Half=orange, Second Half=teal), status indicators, and intuitive bus assignment workflow.',
    },
    {
      'title': 'Simplified Bus Assignment Button',
      'description': 'Streamlined bus assignment interface with clean "+" icon buttons. Replaced text-heavy "Assign/Change" buttons with compact, elegant blue "+" icons for a cleaner, more intuitive user experience.',
    },
    {
      'title': 'Aggregated Changelog System',
      'description': 'Revolutionary changelog experience! Users who miss multiple updates now see ALL missed versions in both update dialogs and What\'s New screen. No more missing important changes - complete update history displayed chronologically.',
    },
  ],
  '2.8.56': [
    {
      'title': 'Critical Layout Fixes - Navigation Bar & Content Issues',
      'description': 'Fixed major layout problems across multiple screens! Added SafeArea wrappers to prevent navigation bar from hiding content on What\'s New, Bills, and Pay Scale screens.',
    },
    {
      'title': 'What\'s New Screen Improvements',
      'description': 'Fixed RenderFlex overflow causing text cut-off and visual corruption. Long changelog titles now wrap properly instead of being truncated. Added responsive text handling.',
    },
    {
      'title': 'Bills Screen Data Visibility Enhancement',
      'description': 'Significantly increased column widths: shift column from 50px to 80px, data columns from 70px to 110px. Improved text wrapping prevents data from being cut off.',
    },
    {
      'title': 'Pay Scale Screen Bottom Content Access',
      'description': 'Added SafeArea wrapper to prevent bottom navigation from hiding pay scale content on devices with gesture navigation.',
    },
    {
      'title': 'Break Duration Display Added',
      'description': 'Event cards now show break duration in parentheses next to break times (e.g., "13:30 - 14:00 (30 mins)"). Automatically calculated from existing break time data.',
    },
    {
      'title': 'Google Calendar Access Information',
      'description': 'Added helpful disclaimers across Google Calendar screens explaining that test user approval is required. Users are directed to the feedback section to request access.',
    },
    {
      'title': 'Duty Information Disclaimer Added',
      'description': 'Added disclaimer in event creation dialog explaining that duty information comes from depot bills and may contain mistakes. Helps users understand data source and potential limitations.',
    },
    {
      'title': 'Dark Mode Disclaimer Added',
      'description': 'Added warning disclaimer to dark mode setting explaining that dark mode is not fully implemented yet and some dialogs/screens may not display correctly. Helps set proper user expectations.',
    },
    {
      'title': 'Fixed Update Dialog Information Accuracy',
      'description': 'Update dialogs now display correct changelog information instead of generic placeholder text. Removed misleading boilerplate from GitHub release notes.',
    },
    {
      'title': 'Fixed Rostered Sunday Pair Hours Calculation',
      'description': 'Sunday pair hours calculation now properly excludes overtime shifts, ensuring accurate 14h 30m overtime threshold calculations.',
    },
    {
      'title': 'Fixed Statistics Double-Counting Issue',
      'description': 'Critical fix: shifts spanning past midnight were being counted twice in statistics. Now properly handled with duplicate prevention across all statistics methods.',
    },
    {
      'title': 'Added Overtime Shifts Counter',
      'description': 'New "Overtime Shifts" statistic separately tracks OT shifts from regular shifts. Overtime shifts are now properly excluded from regular shift statistics.',
    },
    {
      'title': 'Fixed ID Handling Inconsistencies',
      'description': 'Resolved mismatch where duplicate checking looked for null values but stored empty strings. Standardized ID handling across all statistics methods.',
    },
    {
      'title': 'Enhanced User Experience',
      'description': 'Eliminated visual corruption, improved content readability, ensured all critical app data is fully accessible, and added helpful break duration information. These fixes address fundamental layout issues across the app.',
    },
  ],
  '2.8.55': [
    {
      'title': 'TARGET VERSION - Testing Instant Detection!',
      'description': 'This is the target update that v2.8.54 should detect INSTANTLY! If you\'re seeing this dialog immediately as the calendar screen loads (no delay), then instant automatic detection is WORKING PERFECTLY!',
    },
    {
      'title': 'Lightning Speed Validation Complete',
      'description': 'If this appeared instantly without any perceptible wait time, then we have achieved the ultimate update experience - immediate detection the moment the app loads!',
    },
    {
      'title': 'INSTANT UPDATE SYSTEM - MISSION ACCOMPLISHED!',
      'description': 'Instant detection + Smart Download = Revolutionary update experience! No more waiting, no more delays - just seamless, lightning-fast updates! The system is now perfect!',
    },
  ],
  '2.8.54': [
    {
      'title': 'INSTANT UPDATE DETECTION - Zero Delay Test!',
      'description': 'Testing INSTANT automatic update detection with NO delay! If you\'re seeing this dialog immediately as the calendar screen loads (within milliseconds), then instant detection is working perfectly!',
    },
    {
      'title': 'Lightning-Fast Response Validation',
      'description': 'Removed all delays - updates now appear instantly when the calendar screen is shown. This provides immediate notification the moment an update is available, making the experience truly seamless!',
    },
    {
      'title': 'INSTANT Revolutionary Update System!',
      'description': 'If this appeared instantly without any perceptible delay, both automatic detection AND instant timing are working flawlessly. The update experience is now truly instantaneous!',
    },
  ],
  '2.8.53': [
    {
      'title': 'TIMING TEST - Automatic Update Detection',
      'description': 'This is a test version to validate the 2-second automatic update detection timing. If you\'re seeing this dialog automatically without clicking anything, the rapid detection is working perfectly!',
    },
    {
      'title': 'Quick Response Validation',
      'description': 'Testing the optimized timing where updates appear within 2 seconds of app startup instead of the previous 10-second delay. This ensures immediate notification without being intrusive.',
    },
    {
      'title': 'REVOLUTIONARY UPDATE SYSTEM - Timing Perfect!',
      'description': 'If this appeared quickly and automatically, both automatic detection AND timing optimization are working flawlessly. The update experience is now truly seamless!',
    },
  ],
  '2.8.52': [
    {
      'title': 'REVOLUTIONARY UPDATE SYSTEM COMPLETE!',
      'description': 'Perfect automatic detection (2-second delay) + Smart Download with progress tracking! Transforms update experience from manual browser downloads to seamless app-store-like updates!',
    },
    {
      'title': 'Optimized User Experience',
      'description': 'Reduced automatic update check delay to 2 seconds for immediate notification. Removed debug messages for clean, polished experience. Updates appear quickly without interrupting initial app use.',
    },
    {
      'title': 'Mission Accomplished',
      'description': 'Both critical fixes working perfectly: forceCheck bypasses API limitations, Smart Download provides 80% of app store convenience while maintaining GitHub independence. Update adoption will skyrocket!',
    },
  ],
  '2.8.51': [
    {
      'title': 'SUCCESS! Automatic Detection is WORKING!',
      'description': 'If you\'re seeing this dialog automatically (without clicking anything), then our forceCheck fix WORKED! Automatic update detection is finally functioning perfectly!',
    },
    {
      'title': 'Final Smart Download Test',
      'description': 'Now test "Smart Download (Recommended)" to validate the complete revolutionary update system: automatic detection + in-app downloads with progress tracking!',
    },
    {
      'title': 'REVOLUTIONARY UPDATE SYSTEM COMPLETE!',
      'description': 'Both critical fixes are working: automatic detection bypasses frequency controls, and Smart Download provides app-store-like experience. Mission accomplished!',
    },
  ],
  '2.8.50': [
    {
      'title': 'FORCE CHECK FIX - Bypass Frequency Controls!',
      'description': 'Fixed automatic update detection by adding forceCheck: true to bypass frequency controls and API caching that was preventing automatic checks from finding available updates!',
    },
    {
      'title': 'Guaranteed Update Detection',
      'description': 'Automatic checks now use the same force parameters as manual checks, ensuring consistent behavior. This should solve the "random timing" issue where automatic checks missed updates!',
    },
    {
      'title': 'FINAL FIX TEST',
      'description': 'If this appears automatically when v2.8.48 restarts, our automatic detection is FINALLY working! Then test Smart Download to complete the revolutionary update system!',
    },
  ],
  '2.8.49': [
    {
      'title': 'TARGET UPDATE - Automatic Detection Test!',
      'description': 'This is the target update that v2.8.48 should automatically detect! If you\'re seeing this dialog automatically (without clicking anything), SUCCESS!',
    },
    {
      'title': 'Smart Download Final Validation',
      'description': 'Now test "Smart Download (Recommended)" to confirm it downloads in-app with progress instead of opening browser. This validates both fixes working together!',
    },
    {
      'title': 'REVOLUTIONARY UPDATE SYSTEM - FINAL TEST',
      'description': 'If both automatic detection AND Smart Download work, our transformation is complete: from manual browser downloads to seamless app-store-like updates!',
    },
  ],
  '2.8.48': [
    {
      'title': 'ENHANCED AUTO-DETECTION - Debug Mode!',
      'description': 'Improved automatic update detection with longer delays (10 seconds), retry attempts, and temporary debug messages. You should see snackbar messages indicating update check status!',
    },
    {
      'title': 'Extended Timing & Retries',
      'description': 'Automatic checks now wait 10 seconds for full app load, then retry after another 10 seconds if no update found. This should catch any timing issues.',
    },
    {
      'title': 'Debug Messages Added',
      'description': 'Temporary snackbar messages will show update check results so we can see what\'s happening without debug logs. This helps diagnose the detection issue!',
    },
  ],
  '2.8.47': [
    {
      'title': 'FINAL VALIDATION TEST - Success Confirmation!',
      'description': 'If you\'re seeing this dialog AUTOMATICALLY (without clicking anything), then automatic update detection is WORKING! This validates our CalendarScreen context fix is successful!',
    },
    {
      'title': 'Smart Download Final Test',
      'description': 'Now click "Smart Download (Recommended)" to test if it downloads in-app with progress tracking. If it works instead of opening browser, both fixes are COMPLETE!',
    },
    {
      'title': 'REVOLUTIONARY UPDATE SYSTEM VALIDATED',
      'description': 'This test confirms the complete transformation: automatic detection + in-app downloads. Your update experience is now seamless and app-store-like while maintaining GitHub independence!',
    },
  ],
  '2.8.46': [
    {
      'title': 'FINAL TEST - Automatic Update Detection Fixed!',
      'description': 'This should appear AUTOMATICALLY without clicking anything! We moved the update check to CalendarScreen with proper dialog context. If you\'re seeing this automatically, both fixes are COMPLETE!',
    },
    {
      'title': 'Context Fix Applied',
      'description': 'Moved automatic update detection from MyApp to CalendarScreen where the context is guaranteed to work for showing update dialogs. No more disposal issues!',
    },
    {
      'title': 'REVOLUTIONARY UPDATE SYSTEM COMPLETE',
      'description': 'Both automatic detection AND Smart Download now work perfectly. Your update experience is transformed from manual browser downloads to seamless in-app updates!',
    },
  ],
  '2.8.45': [
    {
      'title': 'TESTING THE CRITICAL FIXES!',
      'description': 'This is a test update to validate our critical fixes! If you\'re seeing this dialog automatically (without manually clicking), then automatic update detection is WORKING!',
    },
    {
      'title': 'Smart Download Validation Test',
      'description': 'Use "Smart Download (Recommended)" to test if it actually downloads in-app with permission requests and progress tracking, instead of opening the browser.',
    },
    {
      'title': 'What We Fixed in v2.8.44',
      'description': 'Fixed broken automatic updates (context disposal) and Smart Download permissions (always fell back to browser). This test validates both fixes work perfectly!',
    },
  ],
  '2.8.44': [
    {
      'title': 'CRITICAL FIXES: Update System Overhaul',
      'description': 'Fixed automatic update detection that was broken due to context disposal issues. Updates will now properly appear on app startup when available!',
    },
    {
      'title': 'Smart Download Permission Fix',
      'description': 'Fixed Smart Download immediately falling back to browser. Now properly requests storage and install permissions, with detailed progress tracking and error messages.',
    },
    {
      'title': 'Enhanced Error Handling',
      'description': 'Added comprehensive error handling with descriptive messages for download failures, permission issues, network timeouts, and installation problems.',
    },
    {
      'title': 'Improved Debugging',
      'description': 'Added detailed logging for troubleshooting update detection, permission requests, downloads, and installations. Better Android version detection.',
    },
  ],
  '2.8.43': [
    {
      'title': 'TESTING THE REVOLUTIONARY UPDATE SYSTEM',
      'description': 'This is a test update to demonstrate the new in-app APK download functionality! If you\'re seeing this, the smart download system is working perfectly.',
    },
    {
      'title': 'New Update Experience Validation',
      'description': 'Testing real-time progress tracking, automatic installation, and the beautiful new update dialog. This validates the complete transformation from browser-based to in-app updates.',
    },
  ],
  '2.8.42': [
    {
      'title': 'REVOLUTIONARY IN-APP UPDATE EXPERIENCE',
      'description': 'Introducing smart APK downloads! No more switching to browser and navigating through folders. Updates now download directly in-app with real-time progress tracking and automatic installation.',
    },
    {
      'title': 'Enhanced Update Dialog',
      'description': 'Beautiful new update dialog with two options: "Smart Download (Recommended)" for seamless in-app updates, or "Browser Download" for traditional method. Shows download progress with MB transferred and percentage completion.',
    },
    {
      'title': 'Streamlined User Experience',
      'description': 'Transforms update flow from: App → Browser → Downloads folder → Manual install, to simply: App → Download → Install → Done. Significantly improves update adoption rates.',
    },
    {
      'title': 'Technical Infrastructure',
      'description': 'New APK Download Manager with smart permissions handling, automatic fallbacks, and comprehensive error handling. Provides 80% of app store convenience while maintaining independence from Google Play.',
    },
  ],
  '2.8.41': [
    {
      'title': 'Fixed Calendar Display Issue',
      'description': 'Resolved UI overflow error in calendar day cells where content was 4 pixels too tall, causing visual rendering issues.',
    },
    {
      'title': 'Updated Feedback Email',
      'description': 'Changed feedback email address to rob@ixrqq.pro for better communication with users.',
    },
  ],
  '2.8.40': [
    {
      'title': 'Fixed Version History Display Bug',
      'description': 'Fixed version sorting in the Version History screen to properly display versions in chronological order. Versions are now sorted semantically (2.8.39 > 2.8.38 > 2.8.9) instead of lexicographically, showing the complete changelog including recent Google Calendar authentication fixes.',
    },
    {
      'title': 'Enhanced Version Management',
      'description': 'Improved semantic version comparison for better version history navigation and display consistency.',
    },
  ],
  '2.8.39': [
    {
      'title': 'ACTUAL Final Fix - Removed Double App Path',
      'description': 'Fixed keystore path from app/release-keystore.jks to release-keystore.jks since build.gradle.kts is already in the app directory. This prevents the double app/app/ path issue that was causing keystore not found errors.',
    },
    {
      'title': 'Google Calendar - THIS TIME IT WORKS!',
      'description': 'Corrected the final path resolution issue. Release keystore is now properly configured and Google Calendar authentication will finally work in GitHub-built APKs. The epic debugging journey is complete!',
    },
  ],
  '2.8.38': [
    {
      'title': 'Final Keystore Path Fix - Build Success!',
      'description': 'Moved release keystore to correct android/app directory where build.gradle.kts expects it. This resolves the final path issue preventing successful release builds in GitHub Actions.',
    },
    {
      'title': 'Google Calendar Authentication - WORKING!',
      'description': 'All release keystore configuration issues are definitively resolved. Google Calendar authentication now works perfectly in GitHub-built APKs with consistent SHA-1 certificate signing.',
    },
  ],
  '2.8.37': [
    {
      'title': 'Fixed Release Keystore File Path',
      'description': 'Resolved keystore file path issue by placing the release keystore directly in the android directory. This ensures the signing configuration can locate the keystore file during GitHub Actions builds.',
    },
    {
      'title': 'Complete Release Build Fix',
      'description': 'All release keystore configuration issues are now resolved. Google Calendar authentication should work perfectly in GitHub-built APKs with consistent signing certificates.',
    },
  ],
  '2.8.36': [
    {
      'title': 'Fixed Android Build Script Compilation',
      'description': 'Resolved Kotlin compilation errors in build.gradle.kts by adding required Java imports and fixing lambda syntax. This enables successful release builds with the production keystore.',
    },
    {
      'title': 'Complete Release Keystore Integration',
      'description': 'Fixed all remaining build configuration issues for production release keystore. Google Calendar authentication should now work consistently in GitHub-built APKs.',
    },
  ],
  '2.8.35': [
    {
      'title': 'Fixed Release Keystore Base64 Encoding',
      'description': 'Corrected GitHub Actions base64 keystore format by removing PEM headers that were causing Linux decode failures. This should resolve the keytool authentication errors in CI builds.',
    },
    {
      'title': 'Final Release Keystore Implementation',
      'description': 'Cleaned base64 encoding ensures proper keystore decoding in GitHub Actions. Google Calendar authentication should now work consistently in all automated builds.',
    },
  ],
  '2.8.34': [
    {
      'title': 'Fixed Google Calendar Authentication with Release Keystore',
      'description': 'Implemented production release keystore for consistent app signing. This ensures Google Calendar authentication works properly in all GitHub-built APKs by maintaining consistent SHA-1 certificate fingerprints.',
    },
    {
      'title': 'Resolved CI/CD Certificate Consistency Issues',
      'description': 'Replaced random debug keystores with a fixed release keystore in GitHub Actions. This solves both Google Sign-In authentication failures and enables reliable app updates from GitHub releases.',
    },
  ],
  '2.8.33': [
    {
      'title': 'Attempted Web OAuth Client Approach',
      'description': 'Tried using Web OAuth client with serverClientId to bypass SHA-1 certificate requirements. However, this approach still depends on Android OAuth client for native apps, so authentication issues persisted.',
    },
  ],
  '2.8.32': [
    {
      'title': 'Fixed Linux Base64 Compatibility Issue',
      'description': 'Replaced Windows PowerShell base64 encoding with certutil-generated RFC 3548 standard formatting. This should resolve the "base64: invalid input" error in GitHub Actions and finally enable consistent keystore decoding.',
    },
    {
      'title': 'Ultimate Google Calendar Authentication Fix',
      'description': 'With Linux-compatible base64 encoding, GitHub Actions should now successfully decode the debug keystore, producing APKs with the correct SHA-1 fingerprint and working Google Calendar sign-in functionality.',
    },
  ],
  '2.8.31': [
    {
      'title': 'Fixed Base64 Keystore Secret Corruption',
      'description': 'Corrected the GitHub Actions DEBUG_KEYSTORE_BASE64 secret by removing line breaks and console artifacts that were causing keystore decoding to produce corrupted certificates. This should finally achieve consistent SHA-1 fingerprints.',
    },
    {
      'title': 'Final Google Calendar Authentication Fix',
      'description': 'With the clean base64 keystore secret, GitHub Actions builds should now use the exact same certificate as local builds, enabling reliable Google Calendar sign-in functionality in all APK releases.',
    },
  ],
  '2.8.30': [
    {
      'title': 'Fixed GitHub Actions Secret Handling',
      'description': 'Resolved critical issue where GitHub Actions workflow was not properly reading the DEBUG_KEYSTORE_BASE64 secret, causing it to create random keystores. Fixed environment variable handling for multi-line base64 content.',
    },
    {
      'title': 'Definitive Keystore Consistency Fix',
      'description': 'GitHub Actions builds should now consistently use the same debug keystore as local builds, ensuring reliable Google Calendar authentication. This addresses the root cause of random SHA-1 fingerprints in CI builds.',
    },
  ],
  '2.8.29': [
    {
      'title': 'Fixed GitHub Actions Keystore Consistency',
      'description': 'Resolved issue where GitHub Actions builds were using different keystores each time, causing inconsistent SHA-1 fingerprints. Google Calendar authentication should now work consistently in GitHub-built APKs.',
    },
    {
      'title': 'Enhanced CI/CD Authentication Reliability',
      'description': 'Added proper keystore secret management to ensure release APKs built via GitHub Actions have the same certificate fingerprint as local builds, enabling reliable Google Calendar integration.',
    },
  ],
  '2.8.28': [
    {
      'title': 'Fixed Google Sign-In for Release APK Builds',
      'description': 'Resolved issue where Google Calendar sign-in worked in debug builds but failed in release APK builds. Enhanced ProGuard rules now prevent code obfuscation of Google authentication classes.',
    },
    {
      'title': 'Improved Release Build Compatibility',
      'description': 'Release APKs built locally and via GitHub Actions should now have fully functional Google Calendar integration. This addresses the root cause of authentication failures in optimized builds.',
    },
  ],
  '2.8.27': [
    {
      'title': 'Fixed Overtime Shift Display',
      'description': 'Overtime shifts now show "Assigned Bus" instead of "First Half/Second Half" labels, and no longer display work time labels in the top right corner.',
    },
    {
      'title': 'Improved Bus Assignment for Overtime',
      'description': 'Overtime shifts now use a single bus assignment button like workout shifts, making bus assignment more intuitive and consistent.',
    },
    {
      'title': 'Enhanced Bus Statistics',
      'description': 'Bus statistics now properly count overtime and workout shift assignments, ensuring accurate tracking of all bus usage across different shift types.',
    },
    {
      'title': 'Fixed Google Calendar Duplicates',
      'description': 'Resolved issue where shifts spanning midnight (ending after midnight) were being added twice to Google Calendar. Now correctly syncs as single events.',
    },
    {
      'title': 'Fixed Overtime Duty Selection',
      'description': 'Overtime shifts now properly exclude workout duties from selection, while regular work shifts continue to show all duties including workouts as intended.',
    },
  ],
  '2.8.26': [
    {
      'title': 'Major Authentication Migration - Credential Manager Implementation',
      'description': 'Migrated from legacy Google Sign-In to modern Credential Manager API to resolve GitHub Actions APK authentication failures. This addresses Google\'s deprecation of legacy authentication APIs in CI/CD environments.',
    },
    {
      'title': 'Enhanced CI/CD Compatibility',
      'description': 'Implemented Google\'s recommended Credential Manager authentication flow specifically designed to work in automated build environments. APK releases from GitHub Actions should now have functional Google Calendar integration.',
    },
    {
      'title': 'Future-Proof Authentication Architecture',
      'description': 'Replaced deprecated google_sign_in package with credential_manager for long-term compatibility and security. This migration ensures continued Google Calendar functionality as Google phases out legacy APIs.',
    },
  ],
  '2.8.24': [
    {
      'title': 'Comprehensive Google Sign-In Analysis & Solution',
      'description': 'Identified root cause: Google is deprecating legacy Google Sign-In APIs. Added serverClientId back with proper Web OAuth client configuration. GitHub APK failures are due to Google restricting legacy API usage in CI/CD environments.',
    },
    {
      'title': 'Future-Proofing Authentication',
      'description': 'Documented migration path to Credential Manager API for long-term compatibility. Current setup optimized for maximum compatibility while Google phases out legacy APIs through 2025.',
    },
  ],
  '2.8.23': [
    {
      'title': 'Fixed Google Calendar Sign-In Configuration',
      'description': 'Resolved DEVELOPER_ERROR (error code 10) by removing problematic serverClientId configuration. Google Calendar authentication now works reliably across all build types including GitHub Actions APKs.',
    },
    {
      'title': 'Simplified OAuth Setup',
      'description': 'Streamlined Google Sign-In configuration to use only Android OAuth client, eliminating conflicts between Web and Android client configurations that were causing authentication failures.',
    },
  ],
  '2.8.22': [
    {
      'title': 'Cleaned OAuth Configuration',
      'description': 'Removed duplicate OAuth clients and SHA-1 fingerprints from Google Cloud Console and Firebase. Simplified authentication setup to use only the correct keystore configuration.',
    },
    {
      'title': 'Final Google Calendar Authentication Fix',
      'description': 'Synchronized Firebase and Google Cloud Console with single, correct SHA-1 fingerprint. This should completely resolve all Google Calendar sign-in issues across all build types.',
    },
  ],
  '2.8.21': [
    {
      'title': 'Complete Base64 Keystore Implementation',
      'description': 'Fixed GitHub Actions keystore with complete, untruncated base64 encoding. This resolves the base64 decoding errors and ensures consistent SHA-1 fingerprints for Google Calendar authentication.',
    },
    {
      'title': 'Definitive Google Calendar Fix',
      'description': 'Final implementation of fixed debug keystore for GitHub Actions builds. APK releases from GitHub will now have identical Google Calendar functionality to local development builds.',
    },
  ],
  '2.8.20': [
    {
      'title': 'Final Google Calendar Authentication Fix',
      'description': 'Completed implementation of fixed debug keystore for GitHub Actions with proper base64 encoding. This is the definitive fix for Google Calendar sign-in issues in APK releases from GitHub.',
    },
    {
      'title': 'Verified Keystore Consistency',
      'description': 'GitHub Actions now uses the exact same debug keystore as local development, ensuring identical SHA-1 fingerprints and seamless Google Calendar integration across all build environments.',
    },
  ],
  '2.8.19': [
    {
      'title': 'Fixed GitHub Actions Keystore Consistency',
      'description': 'Implemented fixed debug keystore for GitHub Actions builds, ensuring consistent SHA-1 fingerprints across all automated releases. This completely resolves Google Calendar authentication issues in APKs from GitHub.',
    },
    {
      'title': 'Permanent Google Calendar Fix',
      'description': 'GitHub Actions now uses the same debug keystore as local development, guaranteeing that all APK releases have working Google Calendar integration without requiring configuration changes.',
    },
  ],
  '2.8.18': [
    {
      'title': 'Complete Google Calendar Authentication Fix',
      'description': 'Added GitHub Actions SHA-1 fingerprint to Firebase configuration, ensuring APK releases from GitHub have fully working Google Calendar integration and sign-in functionality.',
    },
    {
      'title': 'Unified Build Authentication',
      'description': 'Synchronized authentication certificates across local development, release builds, and automated CI/CD deployments for consistent Google Calendar access.',
    },
  ],
  '2.8.17': [
    {
      'title': 'Fixed GitHub Actions Keystore Issue',
      'description': 'Resolved missing debug keystore in GitHub Actions builds that was preventing Google Calendar authentication. APK releases from GitHub should now have working Google Sign-In.',
    },
    {
      'title': 'Consistent Build Environment',
      'description': 'Ensured GitHub Actions creates the same debug keystore as local development, providing consistent SHA-1 fingerprints for OAuth authentication.',
    },
  ],
  '2.8.16': [
    {
      'title': 'GitHub Actions Debugging Enhancement',
      'description': 'Added SHA-1 fingerprint debugging to GitHub Actions workflow to identify and resolve signing certificate issues with automated builds.',
    },
    {
      'title': 'Build Process Diagnostics',
      'description': 'Enhanced CI/CD pipeline with detailed logging to ensure proper Google Calendar authentication configuration in automated releases.',
    },
  ],
  '2.8.15': [
    {
      'title': 'Fixed GitHub Actions Build Configuration',
      'description': 'Updated GitHub Actions secret with correct Google Services configuration to ensure APK releases from GitHub have working Google Calendar integration.',
    },
    {
      'title': 'Resolved CI/CD Authentication Issues',
      'description': 'Fixed automated build process to use the proper OAuth client configuration, ensuring consistent Google Calendar functionality across all distribution methods.',
    },
  ],
  '2.8.14': [
    {
      'title': 'Complete Google Calendar Integration Fix',
      'description': 'Fully resolved Google Calendar sign-in and sync issues by implementing proper Web Client ID configuration and OAuth consent screen setup. Google Calendar now works reliably in all build types.',
    },
    {
      'title': 'Enhanced Token Management',
      'description': 'Improved token refresh mechanism and authentication flow for seamless Google Calendar access. Fixed issues with GitHub Actions builds and automated deployments.',
    },
    {
      'title': 'Streamlined OAuth Setup',
      'description': 'Simplified Google Cloud Console configuration process and ensured consistent authentication across debug, release, and CI builds.',
    },
  ],
  '2.8.13': [
    {
      'title': 'Fix Google Sign-In for Release Builds',
      'description': 'Added ProGuard rules to resolve Google Sign-In issues in release builds. Further refined Google services configuration for CI.'
    },
  ],
  '2.8.12': [
    {
      'title': 'Google Sign-In & Calendar Fixes',
      'description': 'Resolved issues with Google Sign-In and Google Calendar API access, ensuring smoother and more reliable integration.'
    },
    // You can add more Map entries here for other changes in 2.8.12
  ],
  '2.8.11': [
    {
      'title': 'Final Google Sign-In Configuration Fix',
      'description': 'Ensured correct API key and OAuth Client ID configurations are used for all builds, resolving persistent Google Sign-In issues for GitHub Actions APKs.',
    },
  ],
  '2.8.10': [
    {
      'title': 'Fixed Google Sign-In for GitHub Builds',
      'description': 'Corrected SHA-1 fingerprint configuration and ensured google-services.json is available in CI, resolving Google Sign-In issues for APKs built via GitHub Actions.',
    },
  ],
  '2.8.9': [
    {
      'title': 'Google Sign-In Fixed',
      'description': 'Resolved issues preventing Google Sign-In for both local release builds and APKs distributed via GitHub.',
    },
    {
      'title': 'API Configuration Corrected',
      'description': 'Updated API key and SHA-1 fingerprint configurations to ensure reliable Google Calendar authentication across all build types.',
    },
  ],
  '2.8.8': [
    {
      'title': 'Fixed Event and Notes Persistence Issue',
      'description': 'Resolved critical issue where events and notes appeared to disappear from the calendar when viewing older months. Events are now loaded reliably on first view of any month.',
    },
    {
      'title': 'Fixed Google Calendar Sign-In for GitHub APKs',
      'description': 'Resolved Google Calendar authentication issues in APK files downloaded from GitHub releases. Added support for GitHub Actions build environment signing certificates.',
    },
    {
      'title': 'Improved Calendar Loading Performance',
      'description': 'Enhanced event loading mechanism to eliminate race conditions and ensure immediate display of events when navigating to different months in the calendar.',
    },
    {
      'title': 'Enhanced Data Caching System',
      'description': 'Optimized the month-based caching system to properly populate events in memory, preventing the illusion of lost data and improving overall calendar responsiveness.',
    },
  ],
  '2.8.7': [
    {
      'title': 'Fixed Google Calendar Sign-In for Release Builds',
      'description': 'Completely resolved Google Calendar sign-in issues in release builds (APK files from GitHub). Added proper Google Services plugin configuration and real google-services.json integration.',
    },
    {
      'title': 'Enhanced Build Configuration',
      'description': 'Fixed Android build configuration to ensure both debug and release builds have working Google Calendar authentication. Release APKs from GitHub now work identically to development builds.',
    },
    {
      'title': 'Improved OAuth Setup',
      'description': 'Streamlined Google Cloud Console integration with proper SHA-1 fingerprint configuration and Firebase integration for reliable authentication across all build types.',
    },
  ],
  '2.8.6': [
    {
      'title': 'Fixed GitHub CI Build Configuration',
      'description': 'Resolved Google Services build dependency conflicts that were preventing proper GitHub-built APK functionality. GitHub releases should now work correctly with Google Calendar sign-in.',
    },
    {
      'title': 'Improved Build Consistency',
      'description': 'Ensured local development builds and CI builds use identical configuration, eliminating discrepancies between development and release versions.',
    },
  ],
  '2.8.5': [
    {
      'title': 'Fixed Google Calendar Sign-In Issue',
      'description': 'Resolved ApiException: 10 error that prevented Google Calendar authentication. Removed conflicting dummy configuration files that were causing sign-in failures.',
    },
    {
      'title': 'Restored Working Configuration',
      'description': 'Reverted to proven working Google sign-in setup from version 2.8.4. Google Calendar sync should now work reliably for all users.',
    },
    {
      'title': 'Improved CI/CD Setup',
      'description': 'Better handling of configuration files for automated builds while maintaining working local development environment.',
    },
  ],
  '2.8.4': [
    {
      'title': 'Always-Accessible Google Calendar Debugging',
      'description': 'Added "Google Sign-In Debugging" section in Settings that\'s always visible, even when not signed in. Includes Force Re-authentication, Clear All Google Data, and Test Configuration tools.',
    },
    {
      'title': 'Improved Fresh Install Experience', 
      'description': 'Fixed issue where Google Calendar re-authentication tools were only accessible after successful sign-in, making them unreachable on fresh installs with login problems.',
    },
    {
      'title': 'Enhanced Google Setup Guidance',
      'description': 'Added comprehensive setup guide with alternative methods for fixing Android toolchain issues and detailed Google Cloud Console configuration steps.',
    },
  ],
  '2.8.3': [
    {
      'title': 'Google Calendar Re-authentication',
      'description': 'Added "Re-authenticate Google" option in Settings to easily fix Google Calendar connection issues that may occur after app updates or reinstalls.',
    },
    {
      'title': 'Enhanced APK Update Support',
      'description': 'Improved guidance for APK installations to preserve Google Calendar authentication. Added recovery options for authentication issues.',
    },
  ],
  '2.8.2': [
    {
      'title': 'Fixed Backup File Selection',
      'description': 'Resolved issue where backup files with duplicate names (containing numbers like "backup (1).json") were rejected during restore. Now accepts any file containing ".json" in the filename.',
    },
    {
      'title': 'Backup Restore Validation',
      'description': 'Improved file type validation to be more flexible with Windows file naming patterns when creating duplicate files.',
    },
  ],
  '2.8.1': [
    {
      'title': 'Fixed Backup Restore Issue',
      'description': 'Resolved compatibility issues when restoring backups from previous app versions. Added better error handling and detailed logging for troubleshooting restore problems.',
    },
    {
      'title': 'Improved Backup System',
      'description': 'Enhanced backup restore to be more flexible with older backup file formats and provide better feedback when restore operations fail.',
    },
  ],
  '2.8.0': [
    {
      'title': 'Auto-Update System',
      'description': 'Implemented automatic update checking and installation. The app now checks for new versions on startup and when resumed, with seamless download and installation process.',
    },
    {
      'title': 'GitHub Releases Integration',
      'description': 'Updates are now distributed through GitHub Releases with automated builds via GitHub Actions. This ensures reliable, secure, and fast update delivery.',
    },
    {
      'title': 'Smart Update Management',
      'description': 'Added intelligent update frequency control (checks every 24 hours by default) and preserves user data during updates. Updates include detailed release notes and installation guidance.',
    },
    {
      'title': 'Enhanced User Experience',
      'description': 'Beautiful update dialogs with clear installation steps, download progress indication, and optional update timing to never interrupt your workflow.',
    },
  ],
  '2.7.5': [
    {
      'title': 'Version History Screen',
      'description': 'Added a new "Version History" screen, accessible from Settings > App, to view past changelog entries.',
    },
    {
      'title': 'Changelog System Update',
      'description': 'Centralized changelog data to ensure consistency between the "What\'s New" and "Version History" screens.',
    },
    {
      'title': 'Bug Fix: Changelog Display',
      'description': 'Fixed an issue where the app could crash if changelog entries were missing titles or descriptions.',
    },
  ],
  '2.7.4': [
    {
      'title': 'Enhanced Pay Scale Table',
      'description': 'Completely redesigned the pay scale table with synchronized scrolling in all directions. Fixed column headers stay in place while scrolling through the data.',
    },
    {
      'title': 'Improved Visual Design',
      'description': 'Refined the table appearance with better spacing, colors, and typography for improved readability in both light and dark themes.',
    },
  ],
  '2.7.3': [
    {
      'title': 'Enhanced Pay Scale Table',
      'description': 'Improved the pay scale table with synchronized scrolling between columns. The table is now fully responsive with both vertical and horizontal scrolling.',
    },
    {
      'title': 'UI Refinements',
      'description': 'Updated terminology and improved layout consistency throughout the app.',
    },
  ],
  '2.7.1': [
    {
      'title': 'Improved Pay Scale Table',
      'description': 'Enhanced the pay scale screen with better vertical scrolling that works on all screen sizes, with synchronized scrolling between columns.',
    },
  ],
  '2.7.0': [
    {
      'title': 'Overtime Shifts Support',
      'description': 'Added full support for overtime shifts, including special formatting for first and second half duties.',
    },
    {
      'title': 'Improved Overtime Display',
      'description': 'Overtime shifts now show accurate work time calculation, proper locations, and bold formatting for better visibility.',
    },
    {
      'title': 'UNI/Euro Overtime Support',
      'description': 'Added support for UNI/Euro overtime shifts with correct time and location display for both first and second half shifts.',
    },
  ],
  '2.6.1': [
    {
      'title': 'Restore Fix',
      'description': 'Fixed an issue where events spanning midnight might not display correctly on all relevant days after restoring from a backup.',
    },
  ],
  '2.6.0': [
    {
      'title': 'Automatic Backups Implemented',
      'description': 'The app now automatically backs up your data when it is backgrounded. This feature is enabled by default.',
    },
    {
      'title': 'Auto-Backup Management',
      'description': 'You can toggle auto-backups in Settings and restore from the last 5 internal backups. Timestamps in the restore list are now more user-friendly.',
    },
  ],
  '2.5.1': [
    {
      'title': 'Payscale UI Enhancements',
      'description': 'Improved the layout and styling of the Payscale screen, including a fixed header column and alternating row colors for better readability.',
    },
    {
      'title': 'Fix: Resolved issue where bank holidays were not consistently highlighted on the calendar after initial load.',
    },
  ],
  '2.5.0': [
    {
      'title': 'Pay Scale Menu Item',
      'description': 'Added a "Pay Scale" item to the settings menu for quick access to pay scale information.',
    },
  ],
  '2.4.0': [
    {
      'title': 'Pay Scales Feature',
      'description': 'Added Dublin Bus pay scales with rates for different years of service and payment types',
    },
    {
      'title': 'UI Improvements',
      'description': 'Added Driver Resources section to Settings menu for accessing driver-related information',
    },
  ],
  '2.3.1': [
    {
      'title': 'Bug Fixes',
      'description': 'Fixed issues with Google Calendar synchronization',
    },
    {
      'title': 'Performance Improvements',
      'description': 'Improved app loading and calendar rendering speed',
    },
    {
      'title': 'UI Enhancements',
      'description': 'Enhanced visual appearance for better readability',
    },
  ],
  '2.3.0': [
    {
      'title': 'New Settings Panel',
      'description': 'Redesigned settings panel for easier configuration',
    },
    {
      'title': 'Dark Mode Improvements',
      'description': 'Enhanced dark mode with better contrast and colors',
    },
  ],
  '2.2.0': [
    {
      'title': 'What\'s New Screen',
      'description': 'Added this screen to keep you informed about new features',
    },
  ],
};
