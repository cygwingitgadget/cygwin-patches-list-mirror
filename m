Return-Path: <SRS0=k3Hz=KF=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e07.mail.nifty.com (mta-snd-e07.mail.nifty.com [IPv6:2001:268:fa04:731:6a:99:e2:27])
	by sourceware.org (Postfix) with ESMTPS id A554C4BA5433
	for <cygwin-patches@cygwin.com>; Fri, 18 Dec 2026 09:31:47 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org A554C4BA5433
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org A554C4BA5433
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2001:268:fa04:731:6a:99:e2:27
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797586309; cv=none;
	b=dMhOrR/yZ2Pa2jna9vaNvuhpd/jvN2DiY8ev5ndTF8ji8Xml9SaxQO3kLbW031kWYyq1wWCkHo+sKvGwg72JEr62RDCndx0Q2e3byidmDIy/ZqFggAnJ0YCWx8/tBohNXRxNB3+Y64hbXd36NM+7Od4Iq/oiwrT7a0TTTFp+fDU=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797586309; c=relaxed/simple;
	bh=LOyCU6q2E0m888SEG++AeH9ys5otpnyN0g4rUKBHO3k=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=KtWLje+uFdWTkZbYF+uGtMbiYYq1G+6twMT3t/8rCiHx4QNnmQGMptr/w7NfjjH4YXSHDY3XZJnBOJmo+5YRPA2BeLdtP3A0VCuQ1MyE/dmFtaQAg2nCleOhSOUBzfmxAOJCiElvHabdySe5niiQDJlXpcUk3S0JhBwWHbrzD6c=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=INaXWsdT
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org A554C4BA5433
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=INaXWsdT
Received: from HP-Z230 by mta-snd-e07.mail.nifty.com with ESMTP
          id <20261218093143613.HTMA.17441.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Fri, 18 Dec 2026 18:31:43 +0900
Date: Fri, 18 Dec 2026 18:31:42 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH/RFC] Cygwin: sockets: return ENOTCONN for fresh INET
 streams
Message-Id: <20261218183142.072e341a562b087a45e84d8e@nifty.ne.jp>
In-Reply-To: <pull.18.cygwin.1795881852239.gitgitgadget@gmail.com>
References: <pull.18.cygwin.1795881852239.gitgitgadget@gmail.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1797586303;
 bh=WmXfSiRwfahPm9voMtsbdtFg99NnAfyORDhvCydGQNI=;
 h=Date:From:To:Subject:In-Reply-To;
 b=INaXWsdT8Z1HQy+bKP8Q5gtj57hLp+5pOCudmB4ijUstWRDUOz9dl0tlW303gF4Cde34JWzu
 rV+ib0eJcJPrcEtPeWJma3cgF79kMGNWlvMB+3OHVXUlZMKs/PlqdUd0grf9N67+nGJB1xMBCa
 8LBa/OrKp1H7tDBKEPteFHofeyZ8i2tdOme1mfdjOCPrX3H4mJI8Fia2mheCdiaG5qCTICjX+4
 tphqqkFQZkw+7yTN0YVtbjeisbIO9VlnZaVebEk0g7VqAgGBV2adFFeX0bma6noFyV0vP1VUxA
 bQEpxaOYtqEvmKhFhSIvxURRT4VmCwzwSbvhTo9RFzzq1kxg==
X-Spam-Status: No, score=-11.1 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS,TXREP,T_FILL_THIS_FORM_SHORT shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Johannes,

Thanks for the PATCH/RFC. I've reviewed the PATCH/RFC with the help of AI.

I reproduced the problem on a current cygwin git head and compared against
Linux; overall the patch looks good to me.

On the unpatched DLL, recv()/read()/recvfrom() on a fresh TCP socket block in
blocking mode and return EAGAIN with MSG_DONTWAIT/O_NONBLOCK. The same
happens on a listening socket and after a refused connect(). On Linux
(Debian, WSL2, kernel 6.18.58) all of these return ENOTCONN. Unconnected UDP
(blocks / EAGAIN) and a non-blocking connect() in progress (EAGAIN) behave
the same on both.

Code review notes:
- wsa_events really is shared (.cygwin_dll_common has IMAGE_SCN_MEM_SHARED),
  and search_wsa_event_slot() zeroes the slot on reuse, so connect_attempted
  cannot leak from a previous socket.
- Setting the flag before ::connect() and in accept4() covers the stream
  socket lifetime; the receive paths (read/readv, recvfrom, recvmsg) all go
  through recv_internal().
- A one-way "attempted" flag avoids the false ENOTCONN of the old
  connect_state check. Also, on the wsock path connect_state is a per-process
  bitfield (the shared one is AF_UNIX-only), so relying on it would indeed be
  wrong.
- recv-unconnected.c fails on the unpatched runtime (SIGALRM at the first
  check) and passes on Linux.
- The patch applies cleanly to both cygwin-3_6-branch and master (only a
  1-line offset in Makefile.am on master).

A few non-blocking comments are inline below. I did not build a patched
cygwin1.dll, so this is code review plus runtime comparison against the
unpatched DLL and Linux.


On Sat, 28 Nov 2026 16:04:12 +0000
"Johannes Schindelin wrote:
> From: Johannes Schindelin <johannes.schindelin@gmx.de>
> 
> Calling recv() on a fresh TCP socket blocks indefinitely, or returns
> EAGAIN in nonblocking mode, instead of ENOTCONN. The receive path waits
> for socket events before calling WSARecv(), but a fresh socket produces
> neither FD_READ nor FD_CLOSE.
> 
> Record whether a connection has been attempted in shared socket state,
> and return ENOTCONN only while that flag is clear. Accepted sockets are
> marked as well. A child can connect an inherited socket without updating
> the parent's local connect_state, so checking that state would bring
> back the HexChat problem fixed by:
> https://github.com/Cygwin/cygwin/commit/b701da7f14e2
> 
> Addresses: https://github.com/msys2/msys2-runtime/issues/400
> Assisted-by: GPT-6 Luna
> Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
> ---
>     Cygwin: return ENOTCONN for fresh TCP sockets
>     
>     Calling recv() on a fresh TCP socket blocks indefinitely, or returns
>     EAGAIN in nonblocking mode, instead of ENOTCONN, as reported in
>     https://github.com/msys2/msys2-runtime/issues/400. This patch tracks
>     connection attempts in shared socket state so it can reject a receive
>     before any connection attempt without rejecting a socket that a forked
>     child has started connecting. It is based on cygwin-3_6-branch.

Just a note: patches normally go to master first. This one applies to
current master too (only a 1-line offset in Makefile.am), so retargeting
should be trivial.

>     The regression test covers fresh blocking and nonblocking receives,
>     accepted sockets, and a child completing connect() before the parent
>     receives. Windows and Fedora CI passed for the existing commit:
>     https://github.com/dscho/cygwin/actions/runs/43392088435
>     
>     I also compared an exact Cygwin 3.6.12 build with a patched prototype.
>     After the child's connect() on an inherited socket returned EINPROGRESS,
>     the parent's recv(MSG_DONTWAIT) returned EAGAIN on both builds. Windows'
>     TCP table showed the same connection in SYN_SENT immediately before and
>     after the receive; accepting it and transferring a byte then succeeded.
>     These local runs used the prototype DLL, not the exact candidate binary.
>     
>     There is a compatibility change when the parent calls blocking recv()
>     before the child starts connecting: the old runtime waits for the later
>     connection, while the patched runtime returns ENOTCONN immediately.
>     Retrying after the child connects succeeds.

FWIW I measured that ordering on Linux as well: the parent's blocking
recv() returns ENOTCONN immediately there too. So the new behaviour matches
Linux and is probably better described as an improvement rather than a
compatibility regression; might be worth saying so explicitly.

> Published-As: https://github.com/cygwingitgadget/cygwin/releases/tag/pr-18%2Fdscho%2Frecv-blocking-vs-non-blocking-v1
> Fetch-It-Via: git fetch https://github.com/cygwingitgadget/cygwin pr-18/dscho/recv-blocking-vs-non-blocking-v1
> Pull-Request: https://github.com/cygwingitgadget/cygwin/pull/18
> 
>  winsup/cygwin/fhandler/socket_inet.cc         |  15 +-
>  winsup/cygwin/local_includes/fhandler.h       |   1 +
>  winsup/testsuite/Makefile.am                  |   1 +
>  .../testsuite/winsup.api/recv-unconnected.c   | 140 ++++++++++++++++++
>  4 files changed, 156 insertions(+), 1 deletion(-)
>  create mode 100644 winsup/testsuite/winsup.api/recv-unconnected.c
> 
> diff --git a/winsup/cygwin/fhandler/socket_inet.cc b/winsup/cygwin/fhandler/socket_inet.cc
> index 5ed0cb0ec..1ca847bf6 100644
> --- a/winsup/cygwin/fhandler/socket_inet.cc
> +++ b/winsup/cygwin/fhandler/socket_inet.cc
> @@ -791,7 +791,11 @@ fhandler_socket_inet::connect (const struct sockaddr *name, int namelen)
>       Set connect_state before calling connect, otherwise a race condition with
>       an already running select or poll might occur. */
>    if (connect_state () == unconnected || connect_state () == connect_failed)
> -    connect_state (connect_pending);
> +    {
> +      if (get_socket_type () == SOCK_STREAM)
> +	InterlockedExchange (&wsock_events->connect_attempted, 1);
> +      connect_state (connect_pending);
> +    }

Because the flag is set before ::connect() runs, a socket whose connect()
failed (e.g. ECONNREFUSED) still has connect_attempted == 1. A blocking
recv() on it then keeps hanging (EAGAIN with MSG_DONTWAIT) as before, while
Linux returns ENOTCONN. Would it make sense to also record the failure
(e.g. a value 2), or to reject when connect_state() == connect_failed? The
shared flag should keep that safe for the parent/child ordering.

>    int res = ::connect (get_socket (), (struct sockaddr *) &sst, namelen);
>    if (!res)
> @@ -910,6 +914,7 @@ fhandler_socket_inet::accept4 (struct sockaddr *peer, int *len, int flags)
>  	      /* No locking necessary at this point. */
>  	      sock->wsock_events->events = wsock_events->events | FD_WRITE;
>  	      sock->wsock_events->owner = wsock_events->owner;
> +	      InterlockedExchange (&sock->wsock_events->connect_attempted, 1);
>  	      sock->connect_state (connected);
>  	      fd = sock;
>  	      if (fd <= 2)
> @@ -1090,6 +1095,14 @@ fhandler_socket_inet::recv_internal (LPWSAMSG wsamsg, bool use_recvmsg)
>    static NO_COPY LPFN_WSARECVMSG WSARecvMsg;
>    bool read_oob = false;
>  
> +  if (get_socket_type () == SOCK_STREAM
> +      && !InterlockedCompareExchange (&wsock_events->connect_attempted, 0, 0))
> +    {
> +      WSASetLastError (WSAENOTCONN);
> +      set_winsock_errno ();
> +      return SOCKET_ERROR;
> +    }
> +

This catches callers that actually call recv(). One related case is
select()/poll(): on Linux poll(POLLIN) on a fresh TCP socket returns POLLHUP
immediately (select reports it readable and writable), whereas on Cygwin/
this patch it never becomes readable, so an event-driven app that waits for
readability before calling recv() will still wait forever. Probably a
separate follow-up, but worth keeping on the radar for the "hangs forever"
report.

>    /* CV 2014-10-26: Do not check for the connect_state at this point.  In
>       certain scenarios there's no way to check the connect state reliably.
>       Example (hexchat): Parent process creates socket, forks, child process
> diff --git a/winsup/cygwin/local_includes/fhandler.h b/winsup/cygwin/local_includes/fhandler.h
> index b7341f277..57fb1f9a8 100644
> --- a/winsup/cygwin/local_includes/fhandler.h
> +++ b/winsup/cygwin/local_includes/fhandler.h
> @@ -546,6 +546,7 @@ struct wsa_event
>    long events;
>    int  connect_errorcode;
>    pid_t owner;
> +  LONG connect_attempted;
>  };
>  
>  class fhandler_socket: public fhandler_base
> diff --git a/winsup/testsuite/Makefile.am b/winsup/testsuite/Makefile.am
> index 65320a8aa..39736f2ce 100644
> --- a/winsup/testsuite/Makefile.am
> +++ b/winsup/testsuite/Makefile.am
> @@ -43,6 +43,7 @@ check_PROGRAMS = \
>  	winsup.api/mmaptest04 \
>  	winsup.api/msgtest \
>  	winsup.api/nullgetcwd \
> +	winsup.api/recv-unconnected \
>  	winsup.api/resethand \
>  	winsup.api/semtest \
>  	winsup.api/shmtest \
> diff --git a/winsup/testsuite/winsup.api/recv-unconnected.c b/winsup/testsuite/winsup.api/recv-unconnected.c
> new file mode 100644
> index 000000000..fa82362c2
> --- /dev/null
> +++ b/winsup/testsuite/winsup.api/recv-unconnected.c
> @@ -0,0 +1,140 @@
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <netinet/in.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <sys/socket.h>
> +#include <sys/wait.h>
> +#include <unistd.h>
> +
> +static void
> +fail (const char *what)
> +{
> +  perror (what);
> +  exit (EXIT_FAILURE);
> +}
> +
> +static void
> +check_unconnected_recv (int nonblocking)
> +{
> +  int fd = socket (AF_INET, SOCK_STREAM, 0);
> +  if (fd < 0)
> +    fail ("socket");
> +
> +  if (nonblocking)
> +    {
> +      int flags = fcntl (fd, F_GETFL);
> +      if (flags < 0 || fcntl (fd, F_SETFL, flags | O_NONBLOCK) < 0)
> +	fail ("fcntl(O_NONBLOCK)");
> +    }
> +
> +  char byte;
> +  /* Keep a broken blocking receive from hanging the test. */
> +  alarm (3);
> +  errno = 0;
> +  ssize_t result = recv (fd, &byte, sizeof byte, 0);
> +  int error = errno;
> +  alarm (0);
> +  if (result != -1 || error != ENOTCONN)
> +    {
> +      fprintf (stderr, "recv(%s): result=%ld errno=%d, expected ENOTCONN\n",
> +	       nonblocking ? "nonblocking" : "blocking", (long) result, error);
> +      exit (EXIT_FAILURE);
> +    }
> +
> +  if (close (fd) < 0)
> +    fail ("close");
> +}
> +
> +static int
> +create_listener (struct sockaddr_in *address)
> +{
> +  int fd = socket (AF_INET, SOCK_STREAM, 0);
> +  if (fd < 0)
> +    fail ("socket(listener)");
> +
> +  memset (address, 0, sizeof *address);
> +  address->sin_family = AF_INET;
> +  address->sin_addr.s_addr = htonl (INADDR_LOOPBACK);
> +  if (bind (fd, (struct sockaddr *) address, sizeof *address) < 0)
> +    fail ("bind");
> +  if (listen (fd, 1) < 0)
> +    fail ("listen");
> +
> +  socklen_t address_len = sizeof *address;
> +  if (getsockname (fd, (struct sockaddr *) address, &address_len) < 0)
> +    fail ("getsockname");
> +  return fd;
> +}
> +
> +static void
> +check_forked_connection (void)
> +{
> +  struct sockaddr_in address;
> +  int listener = create_listener (&address);
> +  /* Create before fork so the child's connect is visible to the parent. */
> +  int client = socket (AF_INET, SOCK_STREAM, 0);
> +  if (client < 0)
> +    fail ("socket(client)");
> +
> +  alarm (10);
> +  pid_t child = fork ();
> +  if (child < 0)
> +    fail ("fork");
> +  if (!child)
> +    {
> +      close (listener);
> +      if (connect (client, (struct sockaddr *) &address, sizeof address) < 0)
> +	_exit (EXIT_FAILURE);
> +      _exit (EXIT_SUCCESS);
> +    }
> +
> +  int peer = accept (listener, NULL, NULL);
> +  if (peer < 0)
> +    fail ("accept");
> +
> +  int status;
> +  if (waitpid (child, &status, 0) < 0)
> +    fail ("waitpid");
> +  if (!WIFEXITED (status) || WEXITSTATUS (status) != EXIT_SUCCESS)
> +    {
> +      fprintf (stderr, "child connect failed\n");
> +      exit (EXIT_FAILURE);
> +    }
> +
> +  if (send (peer, "x", 1, 0) != 1)
> +    fail ("send(to inherited socket)");
> +  char byte;
> +  ssize_t result = recv (client, &byte, sizeof byte, 0);
> +  if (result != 1 || byte != 'x')
> +    {
> +      fprintf (stderr, "recv(after child connect): result=%ld errno=%d\n",
> +	       (long) result, errno);
> +      exit (EXIT_FAILURE);
> +    }
> +
> +  /* Exercise recv() on the socket returned by accept(), too. */
> +  if (send (client, "y", 1, 0) != 1)
> +    fail ("send(to accepted socket)");
> +  result = recv (peer, &byte, sizeof byte, 0);
> +  if (result != 1 || byte != 'y')
> +    {
> +      fprintf (stderr, "recv(accepted socket): result=%ld errno=%d\n",
> +	       (long) result, errno);
> +      exit (EXIT_FAILURE);
> +    }
> +  alarm (0);
> +
> +  if (close (peer) < 0 || close (client) < 0 || close (listener) < 0)
> +    fail ("close");
> +}
> +
> +int
> +main (void)
> +{
> +  check_unconnected_recv (0);
> +  check_unconnected_recv (1);
> +  check_forked_connection ();
> +  return 0;
> +}

The test does its job: it fails on the unpatched DLL (SIGALRM at the first
check) and passes on Linux. Would it make sense to also cover a listening
socket and check that unconnected UDP is still unaffected (blocks / EAGAIN)?
An explicit test for the parent blocking recv() before the child connects
would also document the compatibility note.

> base-commit: ed54dcfd953ac0798802d3ef9deec5ff11edb47b
> -- 
> cygwingitgadget


-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
