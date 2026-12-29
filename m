Return-Path: <SRS0=51/7=KQ=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w07.mail.nifty.com (mta-snd-w07.mail.nifty.com [106.153.227.39])
	by sourceware.org (Postfix) with ESMTPS id 232F241B29D6
	for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 01:51:16 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 232F241B29D6
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 232F241B29D6
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.39
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798509077; cv=none;
	b=Dh0Y2/WULGh7B3Ypa9YqfkqRB6ORDtfgA3e6IPS6pHzNC6qubpEepwSKOzRsfylHoX6x6QGD+9yLf9UxPtlZ4cHqd/weDEHmpXXQl9In43G/uwM11JYSjCxYG+//yZy2quk7TztrVL2JpdD2gs3CWeNw0Mx8tSnOdHFelzYLUBc=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798509077; c=relaxed/simple;
	bh=o6kcLN34yvmiPUF+GlvltaiOUVmaU+sWnblioyeZSCQ=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=JcSeVlaeUgt19RjZYta0hugiXjBu73hfTRdUCJiDSwM1YLeLrbM1NInl2aD3no1MS7R/JzDcaed9ozfvfatociLFijXs6EJ1GzKf1FIoUCx+01cnT87X65Pfwrbf4PPMgB5MvaTrnf31BYNSDtAmm2luLqImMw0GPnsY1mxi6Fs=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=ibyPrNPD
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 232F241B29D6
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=ibyPrNPD
Received: from HP-Z230 by mta-snd-w07.mail.nifty.com with ESMTP
          id <20261229015113506.QELE.18412.HP-Z230@nifty.com>;
          Tue, 29 Dec 2026 10:51:13 +0900
Date: Tue, 29 Dec 2026 10:51:12 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: David Declerck <david.declerck@ocamlpro.com>, Johannes Schindelin
 <johannes.schindelin@gmx.de>
Subject: Re: [PATCH 1/2] Cygwin: fork: lock FIFO client handler lists until
 the child copied them
Message-Id: <20261229105112.5d935dab63bffdd5c01328cc@nifty.ne.jp>
In-Reply-To: <20261214154901.d57096abe2d9c7a4e645b914@nifty.ne.jp>
References: <pull.19.cygwin.1795849462.gitgitgadget@gmail.com>
	<d62679ee4e4a79c636e44d57f6ca22b8e5d651d2.1795849462.git.gitgitgadget@gmail.com>
	<20261214154901.d57096abe2d9c7a4e645b914@nifty.ne.jp>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798509073;
 bh=D3gI8t0bhlTI/QOTT5f+99RX35vADf8NZz5Ke7pIgCs=;
 h=Date:From:To:Cc:Subject:In-Reply-To;
 b=ibyPrNPDztPjsXnAwgcJ3nHqN7Pw729m5WWwhjoKgEJbyxrqh6IV3Z4QaHJZYsWvlh1ClZEr
 KbVFden0hSaq7anpgjw3xRSryk4RZSWcmBS+EvZCSdj/o5at6j//Vbp42gYlPXIELgUUZZm9ir
 NUvgomsbalVRiYwDrSo6jcOrzEgoCdtQXtEJPVzfSvYBA6gW4f/CCwR0YL8EAlm7Xp+1Iv+KHP
 IR1yHfntwb8XpI/ysiJ9WPM1/PS52bNGgPeW8HMmbcWM8GP1P/ci6x/XfeK1qjb1OQomCd3kEO
 mdgM8rH2AtM8GSAR4uMDTJRuhvApadohdkv5OvejF9hoV3RA==
X-Spam-Status: No, score=-11.4 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,NICE_REPLY_A,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Ping Johannes, David?

On Mon, 14 Dec 2026 15:49:01 +0900
Takashi Yano wrote:
> Hi Johannes, David,
> 
> Thanks for the patch. I apporogize for late review.
> 
> I have two concerns.
> (1) O(n^2) complexity.
> (2) Handling of the an already locked FIFOs.
> 
> On Sat, 28 Nov 2026 07:04:21 +0000
> "David Declerck wrote:
> > From: David Declerck <david.declerck@ocamlpro.com>
> > 
> > Forking while a FIFO reader creates new pipe instances can leave the
> > child with handle values it never inherited. Windows snapshots inherited
> > handles at CreateProcessW(), but the child copies the FIFO bookkeeping
> > later. Changes between those two operations can therefore make the
> > child's client list inconsistent with its inherited handles.
> > 
> > Those stale values can coincide with newly allocated child event
> > handles. Closing the inherited FIFO then closes unrelated events,
> > causing subsequent operations to fail with ERROR_INVALID_HANDLE.
> > 
> > Keep each FIFO reader's client list frozen from before process creation
> > until the first child synchronization confirms that copying is complete.
> > Protecting only CreateProcessW() would leave the later copy exposed.
> > Acquire the FIFO client locks before the allocator and cygheap locks:
> > the reader thread can reallocate its list while holding its client lock,
> > so the opposite order could deadlock.
> > 
> > The descriptor table must remain stable while identifying the readers,
> > and a shared handler must not be locked twice. The child already resets
> > its copied client-list lock during FIFO fixup after fork.
> > 
> > Matched private MSYS2 3.6.12 builds corroborate the failure and fix:
> > the unpatched build fails when exercising FIFO churn alongside forks
> > and child event allocation, while the patched build passes. The focused
> > 100-fork, 1000-event regression also passes with the patch under the
> > native test runner and fails without it.
> > 
> > Addresses: https://github.com/msys2/msys2-runtime/pull/402
> > Assisted-by: GPT-6.1 Sol
> > Signed-off-by: David Declerck <david.declerck@ocamlpro.com>
> > Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
> > ---
> >  winsup/cygwin/dtable.cc                 | 19 +++++++++++++++++++
> >  winsup/cygwin/fork.cc                   | 12 ++++++++++++
> >  winsup/cygwin/local_includes/dtable.h   |  1 +
> >  winsup/cygwin/local_includes/fhandler.h |  6 ++++++
> >  4 files changed, 38 insertions(+)
> > 
> > diff --git a/winsup/cygwin/dtable.cc b/winsup/cygwin/dtable.cc
> > index c1c153a1b..b52960ae1 100644
> > --- a/winsup/cygwin/dtable.cc
> > +++ b/winsup/cygwin/dtable.cc
> > @@ -1110,6 +1110,25 @@ dtable::fixup_before_fork (DWORD target_proc_id)
> >    unlock ();
> >  }
> >  
> > +/* Lock or unlock the client handler list of each FIFO reader, once per
> > +   fhandler, while a child is being forked. */
> > +void
> > +dtable::fifo_fork_lock (bool lock_it)
> > +{
> > +  lock ();
> > +  fhandler_base *fh;
> > +  for (size_t i = 0; i < size; i++)
> > +    if ((fh = fds[i]) != NULL && fh->isfifo ())
> > +      {
> > +	size_t j;
> > +	for (j = 0; j < i && fds[j] != fh; j++)
> > +	  continue;
> > +	if (j == i)
> > +	  ((fhandler_fifo *) fh)->fork_lock (lock_it);
> > +      }
> > +  unlock ();
> > +}
> > +
> 
> This algorithm takes O(n^2) complexity. If many FIFOs are opned,
> there is a risk that this could make Cygwin's already slow fork()
> even slower.
> 
> What about adding locked() method which returns current lock
> status? Perhaps, you may want locked() returns `locked` member
> of  af_unix_spinlock_t.
> 
> >  void
> >  dtable::fixup_before_exec (DWORD target_proc_id)
> >  {
> > diff --git a/winsup/cygwin/fork.cc b/winsup/cygwin/fork.cc
> > index 2aa52737c..e3e6e365a 100644
> > --- a/winsup/cygwin/fork.cc
> > +++ b/winsup/cygwin/fork.cc
> > @@ -326,6 +326,12 @@ frok::parent (volatile char * volatile stack_here)
> >    si.lpReserved2 = (LPBYTE) &ch;
> >    si.cbReserved2 = sizeof (ch);
> >  
> > +  /* Keep FIFO readers from changing their client handler lists until
> > +     the child has copied them.  Before the malloc lock: the reader
> > +     thread may realloc while holding its lock. */
> > +  cygheap->fdtab.fifo_fork_lock (true);
> > +  bool fifos_locked = true;
> > +
> >    /* NEVER, EVER, call a function which in turn calls malloc&friends while this
> >       malloc lock is active! */
> >    __malloc_lock ();
> > @@ -418,6 +424,10 @@ frok::parent (volatile char * volatile stack_here)
> >        break;
> >      }
> >  
> > +  /* The child has copied cygheap and heap. */
> > +  cygheap->fdtab.fifo_fork_lock (false);
> > +  fifos_locked = false;
> > +
> 
> What if the FIFO was already locked before calling
> fifo_fork_lock (true);
> ? Is the FIFO unlocked unconditionally here?
> 
> >    /* Restore impersonation */
> >    cygheap->user.reimpersonate ();
> >    fix_impersonation = false;
> > @@ -574,6 +584,8 @@ cleanup:
> >        cygheap->unlock ();
> >        __malloc_unlock ();
> >      }
> > +  if (fifos_locked)
> > +    cygheap->fdtab.fifo_fork_lock (false);
> >  
> >    /* Remember to de-allocate the fd table. */
> >    if (hchild)
> > diff --git a/winsup/cygwin/local_includes/dtable.h b/winsup/cygwin/local_includes/dtable.h
> > index 89c776c2d..93ae4fa40 100644
> > --- a/winsup/cygwin/local_includes/dtable.h
> > +++ b/winsup/cygwin/local_includes/dtable.h
> > @@ -99,6 +99,7 @@ public:
> >    void delete_archetype (fhandler_base *);
> >    void fixup_before_exec (DWORD win_proc_id);
> >    void fixup_before_fork (DWORD win_proc_id);
> > +  void fifo_fork_lock (bool);
> >    void lock () {lock_process::locker.acquire ();}
> >    void unlock () {lock_process::locker.release ();}
> >    inline void reserve (int fd) { fds.reserve (fd); }
> > diff --git a/winsup/cygwin/local_includes/fhandler.h b/winsup/cygwin/local_includes/fhandler.h
> > index b7341f277..24cbcad28 100644
> > --- a/winsup/cygwin/local_includes/fhandler.h
> > +++ b/winsup/cygwin/local_includes/fhandler.h
> > @@ -1490,6 +1490,12 @@ public:
> >    DWORD fifo_reader_thread_func ();
> >    void fifo_client_lock () { _fifo_client_lock.lock (); }
> >    void fifo_client_unlock () { _fifo_client_lock.unlock (); }
> > +  /* Held by fork until the child has copied fc_handler. */
> > +  void fork_lock (bool lock_it)
> > +  {
> > +    if (reader)
> > +      lock_it ? fifo_client_lock () : fifo_client_unlock ();
> > +  }
> >    void record_connection (fifo_client_handler&, bool = true,
> >  			  fifo_client_connect_state = fc_connected);
> >  
> > -- 
> > cygwingitgadget
> > 
> 
> 
> -- 
> Takashi Yano <takashi.yano@nifty.ne.jp>


-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
