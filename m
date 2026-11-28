Return-Path: <SRS0=WEyG=JR=gmail.com=gitgitgadget@sourceware.org>
Received: from mail-vs1-xe2e.google.com (mail-vs1-xe2e.google.com [IPv6:2607:f8b0:4864:20::e2e])
	by sourceware.org (Postfix) with ESMTPS id 493B246BC98E
	for <cygwin-patches@cygwin.com>; Sat, 28 Nov 2026 16:04:14 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 493B246BC98E
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 493B246BC98E
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2607:f8b0:4864:20::e2e
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1795881854; cv=none;
	b=Klgrlxfls8VQ7DK7wNYa02AfTYlrmfGJANlJop7drf+AR7syNxJrH4s2aqWULgT6oiM7SWOW7/+u0B0qr3R3LNKQN5hgcXg+2EjdIb4JQgWrmIwuscn5Idq8JwMw71kZ6BuItiWrvKWY1l4dQ7K/CX7M4NQNvKuvm3NPcXpNHwY=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1795881854; c=relaxed/simple;
	bh=LJDen2QyCsQPY4fLQmkE0IqTprYKcZgJ4IistDZpuEU=;
	h=DKIM-Signature:Message-Id:From:Date:Subject:MIME-Version:To; b=KZS1UbVE8HvfcFEp/Xznvzx9yU6cyDYio60F+CGzS/q0X3pazDMumRmPOhIoT5Xcsabsq3rn6S4ScPu1UM83dk00eaDldZUuZBqJKUEM/+8deCZjmU7VTCUdOm3xv9II9kOjW/cA/WIc4s8h3W1O7f37J7/E1DhwsqE408q4+50=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjauA0aA
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 493B246BC98E
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjauA0aA
Received: by mail-vs1-xe2e.google.com with SMTP id ada2fe7eead31-7cc81984fceso3645636137.0
        for <cygwin-patches@cygwin.com>; Sat, 28 Nov 2026 08:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795881854; x=1796486654; darn=cygwin.com;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lwDM0Qk81G4PApy208Q/OldREa421za1fkD2mwQKusk=;
        b=KjauA0aA1AnHFH97oslaVpKdTTasAKbFbkHgSmqnN6XaxLIALtA0C1K2LKDHLYXhFd
         ZhsyxwJ7nhk7SSkhS6SYnadbGcEZAXKPvyBUJfBQ6DlFF3yr4dE+yjH7B5fgy4bklo1c
         v0oe0b/NMc45VHSsy3FKliAGGkpcqiZlKltQzgm46qU4WSZHSUVzO5awKqK7PXxsWHHa
         Hy0592NxxSniWbMXl06b7PZyK9RfkBN3bgiplwtgO9jCBAFf7PJ6HlY2DUHUk0FS+3Tt
         RT8gUjhxD8f6zg7SqSScoHwJkAXaoTXndQUUokmqgtENb6Ests+5VeBHHwoxpX62UqeX
         vf3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795881854; x=1796486654;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lwDM0Qk81G4PApy208Q/OldREa421za1fkD2mwQKusk=;
        b=EG8K2ZwTCwgh+qdTTWx8n7LdaqFjIuwFUEANnM8qHLvjjEpubLhfHMnc8lZz6Z3uql
         6OMQ9GGfKLgGWJTecZXqEBUWLoqGukVdQzOu2FrZYIlW814Gwpe2ZdhBrO1ytF695ZKB
         W+JV9fATSI8uxHllwy1M7k4pJroyYvIiq0G4wdDEzhD0/9QzohGhKXcw2jaImRgZqFR/
         tGq2yMAaZBH7z5/EmTPP9QXWc2mKh78Eh0s2+tJ62Jg/EYCbOkPOLDpX7HQA3D4MKxTY
         Zog4Lc6KSSdElugMEEnQyNOrpWN1GY3BgDMagTBFl4Y6HC70RUIfX7fZXsnIuRpGeu+M
         f4+A==
X-Gm-Message-State: APuU4Z84K53xfYt7sT6J7YlDJ0xGoyXAo49IaB6/9gE+nlDkYV2ga8Om
	9i4lugY9jomtNdINpxF75R0qoSHKOQDPsPLBuTEuVtFPAnJxADUqVsupLn4PlQ==
X-Gm-Gg: AZFdTZfHta/dmwPYKaSFaLHnyQH1EZaNEVPODp1nvI+AR6tP24cAprwa5JYKhScwdL7
	p22/QdCR1ZBoYGbI2hZMVY+kXlmsFGirVzApH1bGvRgcq8zKfrvIGPst90+7POa96xlaKHltx5B
	JWh6SqpX5MkRpk4IVvO1QvRhZqswj1r9sO/uSfS0dve5/Ero4dcXmzzSojeMiSfmWtN0gC+pTTX
	BLZhmjYlt3wifsZWXHsY2un8eIxDOHSj+S8SpSnTG8WlDY4ihWHrdShQ7l4ThxqceDtkOb2PuNj
	xzfRIQ/l7454FSivyIRy7MHomDgiLghpGj0ZWGnyQbzKPxqIJTXGbfIl54ktDL2YthfHui+S0uF
	8ShbICZ83+yXnIR58HWnTpOM0eBdZB7Z0cHkik90suU+1tmq4m+QSJ1oA4o7Yp5Is441dbHgzec
	m6iD3yZPq7Tf8mFmdZyKFNQIoq69M4I+VesDoNMiBUmxygHpjgEn47BYEWJ3X6OfT0vONdBm37w
	ErfPDvEF8kKSOmPRE+GFQ5sLXHLF0asO5rNmAMQfgwwqQW5zEF2jqiO5GQR0Tgs7VX2nDqTq82d
	eXdgR6MTY8Vs8T01KUTkwTtfxB6M6K8wQYOvXMfIVaHTEooZWftwxsng
X-Received: by 2002:a05:6102:2ad1:b0:7c4:a0e4:1a79 with SMTP id ada2fe7eead31-7d7395c2401mr14646271137.19.1795881853308;
        Sat, 28 Nov 2026 08:04:13 -0800 (PST)
Received: from [127.0.0.1] ([172.200.175.243])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b50besm242800756d6.9.2026.11.28.08.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:04:12 -0800 (PST)
Message-Id: <pull.18.cygwin.1795881852239.gitgitgadget@gmail.com>
From: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 28 Nov 2026 16:04:12 +0000
Subject: [PATCH/RFC] Cygwin: sockets: return ENOTCONN for fresh INET streams
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
To: cygwin-patches@cygwin.com
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>,
    Johannes Schindelin <johannes.schindelin@gmx.de>
X-Spam-Status: No, score=-9.6 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,RCVD_IN_SBL_CSS,SPF_HELO_NONE,SPF_PASS,TXREP,T_FILL_THIS_FORM_SHORT shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

From: Johannes Schindelin <johannes.schindelin@gmx.de>

Calling recv() on a fresh TCP socket blocks indefinitely, or returns
EAGAIN in nonblocking mode, instead of ENOTCONN. The receive path waits
for socket events before calling WSARecv(), but a fresh socket produces
neither FD_READ nor FD_CLOSE.

Record whether a connection has been attempted in shared socket state,
and return ENOTCONN only while that flag is clear. Accepted sockets are
marked as well. A child can connect an inherited socket without updating
the parent's local connect_state, so checking that state would bring
back the HexChat problem fixed by:
https://github.com/Cygwin/cygwin/commit/b701da7f14e2

Addresses: https://github.com/msys2/msys2-runtime/issues/400
Assisted-by: GPT-6 Luna
Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
---
    Cygwin: return ENOTCONN for fresh TCP sockets
    
    Calling recv() on a fresh TCP socket blocks indefinitely, or returns
    EAGAIN in nonblocking mode, instead of ENOTCONN, as reported in
    https://github.com/msys2/msys2-runtime/issues/400. This patch tracks
    connection attempts in shared socket state so it can reject a receive
    before any connection attempt without rejecting a socket that a forked
    child has started connecting. It is based on cygwin-3_6-branch.
    
    The regression test covers fresh blocking and nonblocking receives,
    accepted sockets, and a child completing connect() before the parent
    receives. Windows and Fedora CI passed for the existing commit:
    https://github.com/dscho/cygwin/actions/runs/43392088435
    
    I also compared an exact Cygwin 3.6.12 build with a patched prototype.
    After the child's connect() on an inherited socket returned EINPROGRESS,
    the parent's recv(MSG_DONTWAIT) returned EAGAIN on both builds. Windows'
    TCP table showed the same connection in SYN_SENT immediately before and
    after the receive; accepting it and transferring a byte then succeeded.
    These local runs used the prototype DLL, not the exact candidate binary.
    
    There is a compatibility change when the parent calls blocking recv()
    before the child starts connecting: the old runtime waits for the later
    connection, while the patched runtime returns ENOTCONN immediately.
    Retrying after the child connects succeeds.

Published-As: https://github.com/cygwingitgadget/cygwin/releases/tag/pr-18%2Fdscho%2Frecv-blocking-vs-non-blocking-v1
Fetch-It-Via: git fetch https://github.com/cygwingitgadget/cygwin pr-18/dscho/recv-blocking-vs-non-blocking-v1
Pull-Request: https://github.com/cygwingitgadget/cygwin/pull/18

 winsup/cygwin/fhandler/socket_inet.cc         |  15 +-
 winsup/cygwin/local_includes/fhandler.h       |   1 +
 winsup/testsuite/Makefile.am                  |   1 +
 .../testsuite/winsup.api/recv-unconnected.c   | 140 ++++++++++++++++++
 4 files changed, 156 insertions(+), 1 deletion(-)
 create mode 100644 winsup/testsuite/winsup.api/recv-unconnected.c

diff --git a/winsup/cygwin/fhandler/socket_inet.cc b/winsup/cygwin/fhandler/socket_inet.cc
index 5ed0cb0ec..1ca847bf6 100644
--- a/winsup/cygwin/fhandler/socket_inet.cc
+++ b/winsup/cygwin/fhandler/socket_inet.cc
@@ -791,7 +791,11 @@ fhandler_socket_inet::connect (const struct sockaddr *name, int namelen)
      Set connect_state before calling connect, otherwise a race condition with
      an already running select or poll might occur. */
   if (connect_state () == unconnected || connect_state () == connect_failed)
-    connect_state (connect_pending);
+    {
+      if (get_socket_type () == SOCK_STREAM)
+	InterlockedExchange (&wsock_events->connect_attempted, 1);
+      connect_state (connect_pending);
+    }
 
   int res = ::connect (get_socket (), (struct sockaddr *) &sst, namelen);
   if (!res)
@@ -910,6 +914,7 @@ fhandler_socket_inet::accept4 (struct sockaddr *peer, int *len, int flags)
 	      /* No locking necessary at this point. */
 	      sock->wsock_events->events = wsock_events->events | FD_WRITE;
 	      sock->wsock_events->owner = wsock_events->owner;
+	      InterlockedExchange (&sock->wsock_events->connect_attempted, 1);
 	      sock->connect_state (connected);
 	      fd = sock;
 	      if (fd <= 2)
@@ -1090,6 +1095,14 @@ fhandler_socket_inet::recv_internal (LPWSAMSG wsamsg, bool use_recvmsg)
   static NO_COPY LPFN_WSARECVMSG WSARecvMsg;
   bool read_oob = false;
 
+  if (get_socket_type () == SOCK_STREAM
+      && !InterlockedCompareExchange (&wsock_events->connect_attempted, 0, 0))
+    {
+      WSASetLastError (WSAENOTCONN);
+      set_winsock_errno ();
+      return SOCKET_ERROR;
+    }
+
   /* CV 2014-10-26: Do not check for the connect_state at this point.  In
      certain scenarios there's no way to check the connect state reliably.
      Example (hexchat): Parent process creates socket, forks, child process
diff --git a/winsup/cygwin/local_includes/fhandler.h b/winsup/cygwin/local_includes/fhandler.h
index b7341f277..57fb1f9a8 100644
--- a/winsup/cygwin/local_includes/fhandler.h
+++ b/winsup/cygwin/local_includes/fhandler.h
@@ -546,6 +546,7 @@ struct wsa_event
   long events;
   int  connect_errorcode;
   pid_t owner;
+  LONG connect_attempted;
 };
 
 class fhandler_socket: public fhandler_base
diff --git a/winsup/testsuite/Makefile.am b/winsup/testsuite/Makefile.am
index 65320a8aa..39736f2ce 100644
--- a/winsup/testsuite/Makefile.am
+++ b/winsup/testsuite/Makefile.am
@@ -43,6 +43,7 @@ check_PROGRAMS = \
 	winsup.api/mmaptest04 \
 	winsup.api/msgtest \
 	winsup.api/nullgetcwd \
+	winsup.api/recv-unconnected \
 	winsup.api/resethand \
 	winsup.api/semtest \
 	winsup.api/shmtest \
diff --git a/winsup/testsuite/winsup.api/recv-unconnected.c b/winsup/testsuite/winsup.api/recv-unconnected.c
new file mode 100644
index 000000000..fa82362c2
--- /dev/null
+++ b/winsup/testsuite/winsup.api/recv-unconnected.c
@@ -0,0 +1,140 @@
+#include <errno.h>
+#include <fcntl.h>
+#include <netinet/in.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/socket.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+static void
+fail (const char *what)
+{
+  perror (what);
+  exit (EXIT_FAILURE);
+}
+
+static void
+check_unconnected_recv (int nonblocking)
+{
+  int fd = socket (AF_INET, SOCK_STREAM, 0);
+  if (fd < 0)
+    fail ("socket");
+
+  if (nonblocking)
+    {
+      int flags = fcntl (fd, F_GETFL);
+      if (flags < 0 || fcntl (fd, F_SETFL, flags | O_NONBLOCK) < 0)
+	fail ("fcntl(O_NONBLOCK)");
+    }
+
+  char byte;
+  /* Keep a broken blocking receive from hanging the test. */
+  alarm (3);
+  errno = 0;
+  ssize_t result = recv (fd, &byte, sizeof byte, 0);
+  int error = errno;
+  alarm (0);
+  if (result != -1 || error != ENOTCONN)
+    {
+      fprintf (stderr, "recv(%s): result=%ld errno=%d, expected ENOTCONN\n",
+	       nonblocking ? "nonblocking" : "blocking", (long) result, error);
+      exit (EXIT_FAILURE);
+    }
+
+  if (close (fd) < 0)
+    fail ("close");
+}
+
+static int
+create_listener (struct sockaddr_in *address)
+{
+  int fd = socket (AF_INET, SOCK_STREAM, 0);
+  if (fd < 0)
+    fail ("socket(listener)");
+
+  memset (address, 0, sizeof *address);
+  address->sin_family = AF_INET;
+  address->sin_addr.s_addr = htonl (INADDR_LOOPBACK);
+  if (bind (fd, (struct sockaddr *) address, sizeof *address) < 0)
+    fail ("bind");
+  if (listen (fd, 1) < 0)
+    fail ("listen");
+
+  socklen_t address_len = sizeof *address;
+  if (getsockname (fd, (struct sockaddr *) address, &address_len) < 0)
+    fail ("getsockname");
+  return fd;
+}
+
+static void
+check_forked_connection (void)
+{
+  struct sockaddr_in address;
+  int listener = create_listener (&address);
+  /* Create before fork so the child's connect is visible to the parent. */
+  int client = socket (AF_INET, SOCK_STREAM, 0);
+  if (client < 0)
+    fail ("socket(client)");
+
+  alarm (10);
+  pid_t child = fork ();
+  if (child < 0)
+    fail ("fork");
+  if (!child)
+    {
+      close (listener);
+      if (connect (client, (struct sockaddr *) &address, sizeof address) < 0)
+	_exit (EXIT_FAILURE);
+      _exit (EXIT_SUCCESS);
+    }
+
+  int peer = accept (listener, NULL, NULL);
+  if (peer < 0)
+    fail ("accept");
+
+  int status;
+  if (waitpid (child, &status, 0) < 0)
+    fail ("waitpid");
+  if (!WIFEXITED (status) || WEXITSTATUS (status) != EXIT_SUCCESS)
+    {
+      fprintf (stderr, "child connect failed\n");
+      exit (EXIT_FAILURE);
+    }
+
+  if (send (peer, "x", 1, 0) != 1)
+    fail ("send(to inherited socket)");
+  char byte;
+  ssize_t result = recv (client, &byte, sizeof byte, 0);
+  if (result != 1 || byte != 'x')
+    {
+      fprintf (stderr, "recv(after child connect): result=%ld errno=%d\n",
+	       (long) result, errno);
+      exit (EXIT_FAILURE);
+    }
+
+  /* Exercise recv() on the socket returned by accept(), too. */
+  if (send (client, "y", 1, 0) != 1)
+    fail ("send(to accepted socket)");
+  result = recv (peer, &byte, sizeof byte, 0);
+  if (result != 1 || byte != 'y')
+    {
+      fprintf (stderr, "recv(accepted socket): result=%ld errno=%d\n",
+	       (long) result, errno);
+      exit (EXIT_FAILURE);
+    }
+  alarm (0);
+
+  if (close (peer) < 0 || close (client) < 0 || close (listener) < 0)
+    fail ("close");
+}
+
+int
+main (void)
+{
+  check_unconnected_recv (0);
+  check_unconnected_recv (1);
+  check_forked_connection ();
+  return 0;
+}

base-commit: ed54dcfd953ac0798802d3ef9deec5ff11edb47b
-- 
cygwingitgadget
