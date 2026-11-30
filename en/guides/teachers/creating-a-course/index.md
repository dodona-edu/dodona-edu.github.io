---
title: "Creating a course"
description: "Tutorial: creating a course"
order: 2
---

# Creating a Course

:::tip Important

You need extra rights to create a course. You can easily request these rights by filling out [this form](https://dodona.be/en/rights_requests/new) after logging in. We will grant your account the necessary access rights as soon as possible.

:::

If you have the necessary rights on Dodona, you can easily create a course yourself. You do this by clicking on the `Create a new course` button in the upper right corner of the [course overview](https://dodona.be/en/courses). From the landing page, you can reach this overview by clicking on `Browse all courses on Dodona`.

![Course overview page with the Create a new course button in the top right corner](./courses-new-link-en.png)

To create a new course, there are two options. Either you start from an existing course and copy the content, or you create a completely new course. Choose one of the two options to make your choice. If you choose to start with an empty course, you can go directly to the [section on course properties](#course-properties).

![First step of the new course page with the Empty course and Existing course options](./course-new-options-en.png)

## Copy Course

::: tip Quick Copy

If you want to quickly copy an existing course, follow these steps:
* Navigate to the course you want to copy.
* Click on the three vertical dots `⋮` in the bottom right corner of the top card of the course.
* Choose `Copy this course`.

![Bottom-right corner of the course header card with the open kebab menu showing the Copy this course row](./course-fast-copy-en.png)

:::

If you have chosen to copy an existing course, you will see a list of all visible courses on Dodona. You can filter using the search bar to quickly find the desired course. Click the name of a course to open it in a new tab. This way, you can quickly check if this is the correct course. Click anywhere else in its row to choose it.

![List of visible courses to copy from, with a search bar, filters and a radio button per row](./course-new-copy-course-options-en.png)

Next, you need to specify which elements of the course you want to copy. The series structure, including descriptions, is always copied. You can then choose whether to copy the exercises, deadlines, and course administrators. You can also choose to set all copied series to hidden by default. This is very useful if you do not want to release the entire course to your students yet.

![The first two steps marked as done with their answers under them, and the options for which elements to copy from the chosen course: exercises, deadlines, administrators, and default series visibility](./course-new-copy-en.png)

::: warning Private exercises are not allowed in the copy yet

If the course you copy uses private exercises, the copy cannot use them yet: a course only gets access to a repository's private exercises once that course is added to the repository's list of approved courses. Copying a course does not do this automatically, even if the original course already had access. On the copy's course page, such an exercise is therefore shown without a link, with an orange warning icon next to it.

If you administer the repository the exercise comes from, you can click this icon to add the course to the repository's approved courses. This grants access to every private exercise from that repository at once. If you don't administer the repository, contact its administrator, or remove the exercise from the course. The administrator can also add the course from the repository's `Approved courses` page, using the `Add courses` button.

:::

:::tip A new academic year
Teaching the same course again next year? Copy last year's course and give the copy the new academic year, rather than reusing the old course. Dodona archives courses after their academic year, so every group of students keeps its own course with its own submissions and results. The FAQ explains [why courses are archived](/en/faq/courses/#why-is-my-course-archived).
:::

## Course Properties

Finally, you need to set a few things about the course itself, such as the name and instructor. These are pre-filled with the values of the copied course if that option was chosen. The following properties can be set:

![New course form with the Name, Teacher, Draft course, Academic year, Language and other properties](./course-new-empty-en.png)

* `Name`: a name for the course. Different courses can have the same name, but it is advisable to give courses a unique name whenever possible.

* `Teacher`: the name or names of the instructors of the course.

* `Draft course`: whether the course is a draft. Draft courses let you prepare a course before it's available to students. A draft course can also serve as a template or content bank to copy exercises and reading activities into other courses. It can't have an academic year, and its `Questions` and access-rights options can't be changed either. Students are never able to see draft courses.

* `Academic year`: the academic year in which the course is offered.

* `Language`: the natural language in which the course is given. This can be set to any of the supported languages (e.g. Dutch, English, French, ...). It is optional and helps users find courses in their preferred language. Additionally, the course language determines in which language the activities in the course are shown: if an activity has a description available in the course language, that description will be used.

* `Programming language`: the programming language that is used in the course. This is optional and only used to help users find courses in their preferred programming language.

* `Description`: an optional piece that is displayed at the top of the course page. For formatting the description, you can use [Markdown](https://en.wikipedia.org/wiki/Markdown). Dodona uses [kramdown](https://kramdown.gettalong.org) for rendering Markdown, which supports many extensions of the standard Markdown. For more explanation on how this formatting works, you can go [here](/en/references/exercise-description/).

* `Questions`: these settings determine whether students can ask questions on their code in the course, and if a draft answer is automatically generated. The draft answer is never shown directly to students, you decide as a teacher whether to use it or not.

### Access Rights

* `Who can see this course`: this setting determines whether non-registered users can see the course. The following values can be set:

  * `Only users of the configured institution`: the course is only accessible to users of the set educational institution (see `Educational Institution` above) and a direct link (see next item).

  * `Only registered users`: only registered users can see the course in the courses overview. There is an icon to indicate to course members that other users cannot see the course on the course page itself. Only registered users can navigate to this page. Other users can only register for the course if they use a direct registration link.

* `Secret link`: when creating a course, a secret link is automatically generated as an access mechanism for hidden courses. With this link, users who normally can't see your course can get access to it and register themselves. This can be used to give users from outside your institution access to your institution-only course. You can find the secret link on the course edit page.

  ![Secret link field on the course edit page](./course-hidden-registration-link-en.png)

  The access link has the advantage that users do not have to search for the course themselves in the course overview and that they immediately receive a request to register for the course if they have not already done so. As a course administrator, you are responsible for sharing the registration link only with non-registered users who are allowed to register for a hidden course.

* `How do you want to approve new registrations`: this setting determines how users can register for the course. The following values can be set:

  * `Open`: Everyone who can see the course can register for it (this includes anyone accessing the course via the secret link).

  * `Moderated`: Everyone who can see the course can submit a registration request, but they are only fully registered once approved by a course administrator.

  * `Closed`: users cannot register themselves for the course.

  ::: tip Important

  If you adjust the registration procedure, existing registrations for the course remain valid, and registration requests for the course remain open. You must adjust the existing registration status of course users yourself.

  :::

Once everything is set to your liking, click the `Create Course` button to finalize your course creation.

After creating the new course, you will automatically navigate to the course page, where you can see that you are automatically registered as a course user and that you are designated as a course administrator.

![Course page right after creation, with the current user registered as course administrator](./course-created-en.png)
