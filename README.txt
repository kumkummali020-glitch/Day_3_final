========================================================================
  DAY 3 FINAL - PORTABLE ADVANCED JAVA DISTRIBUTION (WINDOWS 64-BIT)
========================================================================

This folder is a self-contained portable package. You can copy the
entire "Day_3_final_Portable" folder to another Windows 64-bit computer
(via USB drive or ZIP) and run both mini-projects WITHOUT installing
Java JDK, Java JRE, Apache Maven, or Apache Tomcat.

------------------------------------------------------------------------
HOW TO RUN
------------------------------------------------------------------------
1. Copy the entire "Day_3_final_Portable" folder to any location on a
   Windows 64-bit computer (paths with spaces are supported).
2. Double-click "RUN_PROJECT.bat".
3. Wait a few seconds for Tomcat to start. Both mini-projects will open
   automatically in your default web browser:
   - Mini Project 1 (Student Registration):
     http://localhost:8080/Project_09_Student_Registration/
   - Mini Project 2 (Student Marks MVC):
     http://localhost:8080/Project_10_Student_Marks_MVC/
4. When finished, double-click "STOP_TOMCAT.bat" to shut down Tomcat
   safely without affecting any other Java applications.

------------------------------------------------------------------------
WHAT IS INCLUDED
------------------------------------------------------------------------
- jre\      : Custom Java 25 runtime image generated with jlink
- tomcat\   : Apache Tomcat 10.1.62 (with Mini Projects 1 & 2 deployed)
- wars\     : All 10 prebuilt WAR files (8 practice problems + 2 mini-projects)
              To run any practice problem (1-8), copy its .war file from
              "wars\" into "tomcat\webapps\" and open:
              http://localhost:8080/<WAR_FILENAME>/

------------------------------------------------------------------------
LICENSING & REDISTRIBUTION
------------------------------------------------------------------------
1. Java Runtime (jre\):
   Built from Oracle JDK 25 using jlink, governed by the Oracle No-Fee
   Terms and Conditions (NFTC). All legal notices are preserved in jre\legal\.
2. Apache Tomcat (tomcat\):
   Apache Tomcat 10.1.62 is licensed under the Apache License, Version 2.0.
   Required LICENSE, NOTICE, RELEASE-NOTES, and RUNNING.txt files are
   preserved in tomcat\.
3. GitHub Note:
   Do NOT commit "Day_3_final_Portable\" to GitHub because it contains
   large binary runtime/server files (jre\ and tomcat\). Keep only the
   source repository "Day_3_final\" on GitHub.
========================================================================
