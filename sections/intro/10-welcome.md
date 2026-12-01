# Welcome To The Course

Welcome, and thank you for joining. A Git repository remembers every change ever made to it, but that memory is only useful when you can read it. This course answers three questions you will ask again and again: what happened in this project, which commit is this, and who wrote this line and why? You will run every command yourself on a practice machine, and you will see the real output of each one.

This page tells you who the course is for, what you will be able to do, and how the course works. Read it once before you start. It takes about five minutes.

## Who this course is for

This course is for people who are new to Git. You do not need to be a programmer. You should know how to open a terminal, move into a folder with `cd`, and make a commit with `git add` and `git commit`. A terminal is a window where you type commands as text, and the program that reads them is called a shell. The course explains every new Git term the first time it appears.

The course is the third part of the Git Fundamentals track. The earlier parts show you how to set up Git and make commits. This part shows you how to read the history those commits build up. The later parts, on undoing mistakes, branches and working with others, all start by reading the history first.

## What you will be able to do

When you finish this course, you will be able to:

- List the history of a project in a long or a short form, as a graph, and only for one author or one file.
- Name any commit by its hash, by a branch or tag name, or relative to `HEAD`, and show what it changed.
- Find who wrote a line of a file and when, and search the files of a project for a word.

## Words you will see

A few words come back on almost every page. The course uses the real Git terms, because these are the words you meet in Git's output, in its help pages and in other people's projects.

- **Repository:** a project folder whose history Git records. The history lives in a hidden folder called `.git`.
- **Commit:** a saved snapshot of the files in a repository, with a message, an author and a date.
- **History:** all the commits of a repository, each one linked to the commit that came before it.
- **Branch:** a name that points to the newest commit of one line of work, such as `main`.

Each module defines the other terms it needs when they first appear.

## The examples

The examples use a few small, made-up projects with short names: `orbit`, `beacon`, `relay` and `station`. The people who make commits in the examples have made-up names too, such as Nova Reyes and Kai Okafor. The names have no technical meaning. They are just easy to tell apart in a command or in Git's output.

In a lab, the project folder gets a number at the end, for example `beacon-132-010-01-01`, so that each lab has its own folder.

## How the course is laid out

The course has one section with a short introduction and a few modules. Each module covers one topic. A module has four kinds of pages. The landing page lists the goals, what you should know first and the order of the parts. The parts do the real teaching, one idea per part. A graded lab comes right after the part it practises. The summary page closes the module and repeats the key ideas.

Each module comes with a playground. A playground is a private, ungraded practice machine that runs on your computer. It is a small Linux virtual machine (a complete computer simulated by a program on your real computer) with Git already installed. You use it to follow the hands-on steps in the parts. Labs run in their own separate machine, so you can try things in the playground without any risk to your lab score.

## How to read a page

Each part reads like a short chapter of a book. It opens with the problem it solves, explains how Git handles it, and then shows it on the playground. You run each command yourself and compare your output with the output on the page. Allow about 15 minutes per part, including the hands-on steps.

Each part ends with a "Common pitfalls" box. It lists the mistakes people make most often with that topic. Read it carefully, because the labs check exactly these details.

When you reach a lab, try to solve the task on your own first. The task says what you start with, what to do and how you know you are done. The platform checks your work when you submit. Open the solution only when you are done or truly stuck.

Ready? The next page shows you how to set up your machine for the course.
