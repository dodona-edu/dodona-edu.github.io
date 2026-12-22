---
title: "Series settings"
description: "Reference: exercise series settings"
order: 6
---

# Series settings

When you [create or copy an exercise series](../exercise-series-management/#create-an-exercise-series), you land on the series form.
You can return to this form at any time by choosing `Edit` in the series action menu or on the `Manage series` page.
This page describes all the properties you can set on that form.

![Series form with the kind picker, name, deadline, description editor, and visibility options](../exercise-series-management/series-form-en.png)

## Name

The name of the exercise series.
Within a course, different exercise series can have the same name, but it is advisable to give each exercise series a unique name.

## Deadline

An optional deadline that indicates until when solutions submitted for exercises in this series will be considered.
Students can continue to submit solutions for exercises in the series after the deadline and will still receive feedback.
However, these submissions will not be considered in determining their submission status for the exercises in the series.
This cannot be set for an optional series.

::: tip Important

The submission status for students is always dynamically calculated based on the deadline.
If the deadline is adjusted, the submission status for a particular exercise may change.
Keep this in mind if you set the deadline to an earlier time.
:::

Click on the input field or the calendar button to set the date and time of the deadline.
Select the deadline in the time zone set in your user profile.
Other users will see the deadline in the time zone set in their user profile.

![Deadline field with the date picker calendar open](./series-calendar-open-en.png)

Click the delete button to remove a set deadline.

![Deadline field with the clear button to remove the set deadline](./series-calendar-clear-en.png)

## Description

An optional description that users see when viewing the exercise series in the course.
You can use [Markdown](/en/references/exercise-description/#markdown) to format the description.

## Visibility

This determines whether users can see the exercise series. The following values can be set for this property:

* `Visible for everyone`: All users see the exercise series on the course page.

* `Only visible via secret link`: Students only see the exercise series on the course page after they have opened its [secret link](#secret-link).
  Course administrators always see the series, with a clear message about its visibility.
  You can give students access to this series by sending them its secret link.
  A dashed border and a crossed-out eye next to the name mark the series as hidden, both for you and for the students who have access.

* `Hidden for students`: Only course administrators see the exercise series on the course page.
  There is a clear message indicating that other users cannot see the exercise series there.

* `Visible for students after start time`: The exercise series is not visible to students until the start time you specify.
  You can set the start time in the same way as the deadline.

![Three series cards on the course page, each showing its blue visibility banner: visible after a start time, hidden for students, and only visible via secret link with a dashed border](./series-visibility-messages-en.png)

## Secret link

When creating a series that is only visible via secret link, a secret link is automatically generated to provide access to this series.
Without this link, users cannot see this exercise series.

A student who opened the secret link once keeps access to the series afterwards, also in a later session or on another device, without needing the link again.
The series is then also listed on the course page for that student, and counts towards their progress in the course.
Students who never opened the link cannot open the series or its learning activities, and cannot submit solutions in it, even with a direct link to one of its activities.

You can find the secret link for an exercise series at the bottom of the edit page for that series.

![Secret link field at the bottom of the series edit page](./series-hidden-link-en.png)

You can easily generate a new secret link by clicking the renew button.
This can be useful if you accidentally shared the link with someone who should not have it.
Note that the old link will no longer work once you generate a new one, and that students who opened the old link lose their access until they open the new one.
Students who already started an assessment in the series keep their access.

![Renew button next to the secret link field](./series-hidden-link-reset-en.png)

## Advanced settings

* `Hide the "Class progress" visualisation for students`: For an exercise, the progress of all users in the course is shown.
  Here you can see how many students have already started or finished an exercise.
  This visualization can be valuable for students, but you might want to disable it for exams.

* `Number learning activities`: If this setting is active, each exercise and reading activity is given a sequential number, starting with 1.
  This number is displayed in titles and listings and can make it easier to communicate about these activities.

## Assessment options

If you picked `Assessment series` as the kind at the top of the form, an extra `Assessment options` section appears with the assessment password and the `Restrict Dodona to assessment content` and `Automatically stop assessment sessions` settings.
These options, and running a test or exam in general, are covered in the [assessments and exams guide](../assessments/).
