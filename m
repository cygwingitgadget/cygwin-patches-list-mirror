Return-Path: <SRS0=KZKO=JT=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e05.mail.nifty.com (mta-snd-e05.mail.nifty.com [106.153.226.37])
	by sourceware.org (Postfix) with ESMTPS id 92B25484C2AA
	for <cygwin-patches@cygwin.com>; Mon, 30 Nov 2026 02:07:15 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 92B25484C2AA
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 92B25484C2AA
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.226.37
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796004437; cv=none;
	b=uNzwIClcKe0SwScqowpgtLQrM8Ep6DRz/KinLzksJQIeUXlX/hN1cxh/zSDtbtLROz2E61CN5yHWDJXug5qJob8LquRcd5p3/zRDzy/8P6M5lBX0GWiFZy1odvgpyW+RJEXLmSU1o/IAtcw7RrFk0guBKKQ/3km2QDm5gvjgKx4=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796004437; c=relaxed/simple;
	bh=6UZ8/h8KuCAKvZcbrovPXyr7qzKqZk3uEX5NnOQjCFk=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=ihDtYt4/4igLgbREQ9aX71+92q2GYohvSpWVjvUT2yhoEkybxznn4bXHeMYP4I+svCJ3bGc43jInFZBSXjxrbb2s3FdEjtyJbOEOjhdaRPqzr31hIHagH5yCIMlzVs2geSqB379YJ0nuJPDSJIPcumP7az+zJywltpkEH6PYvUs=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=ECCBs1aW
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 92B25484C2AA
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=ECCBs1aW
Received: from HP-Z230 by mta-snd-e05.mail.nifty.com with ESMTP
          id <20261130020711886.IQZS.102121.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Mon, 30 Nov 2026 11:07:11 +0900
Date: Mon, 30 Nov 2026 11:07:10 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH] Cygwin: pty: Do not use terminfo to determine the
 terminal capability
Message-Id: <20261130110710.77a1d0a254ec9e34e8543d23@nifty.ne.jp>
In-Reply-To: <c91b3be9-3f14-8baf-7fd6-825a2cbce1be@gmx.de>
References: <20261030141034.11993-1-takashi.yano@nifty.ne.jp>
	<c91b3be9-3f14-8baf-7fd6-825a2cbce1be@gmx.de>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1796004431;
 bh=on5T+v8VPDQKUA530IYf9DDfAsoZnudbkBhuqju5gMg=;
 h=Date:From:To:Subject:In-Reply-To;
 b=ECCBs1aWK/HkVWVP3pcijLKwOeMMV8oyow+vx7pei59VHQm1GUaKnrHQmLuqZ+xFPA9eHl3B
 R4cOUxcyCXs+UJJqUoK9QgA86ojSOO8xUEolfuOyHHS5No47gAKdKwDjy9vYUbxHuNdFCUBbaq
 +qQKzU8QyKZyxXnUXrZ8E6k54kyM/vbc9zgAGS4Z9SAi9waKbd7sN9uFOf52xG8EpBkCtOEYuQ
 PE9IN0zmUXltvP5cw6uweX/oESNCfJTSQQQN4xw79TOQc6ffrG8ER0tgjodYu/L1JM7BpliiGu
 mkD7iY1IXyHZFmTaFfowdngqj5FgEXQGyX+1CNVzw4aqrpeA==
X-Spam-Status: No, score=-11.5 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,NICE_REPLY_A,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Johannes,

Thanks for the review.

On Fri, 27 Nov 2026 14:18:11 +0100 (CET)
Johannes Schindelin <Johannes.Schindelin@gmx.de> wrote:

> Hi Takashi,
> 
> On Fri, 30 Oct 2026, Takashi Yano wrote:
> 
> > Currently, pty checks whether the terminal has ANSI escape sequences
> > support which is needed by pseudo console using terminfo. If not, pty
> > does not start psuedo console. However, it does not seem natural for a
> 
> s/psuedo/pseudo/
> 
> > POSIX emulation layer to refer to terminfo. This patch disables terminfo
> > lookups and relying solely on checking the CSI6n responce with a
> > timeout.
> > 
> > Fixes: 4e08fe42c9f3 ("Cygwin: pty: Disable pseudo console if TERM does not have CSI6n.")
> 
> Thank you for working on this!
> 
> > Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
> > Reviewed-by:
> > 
> > ---
> >  winsup/cygwin/fhandler/pty.cc | 76 +----------------------------------
> >  1 file changed, 2 insertions(+), 74 deletions(-)
> > 
> > diff --git a/winsup/cygwin/fhandler/pty.cc b/winsup/cygwin/fhandler/pty.cc
> > index 6d0183f5d..39525bd08 100644
> > --- a/winsup/cygwin/fhandler/pty.cc
> > +++ b/winsup/cygwin/fhandler/pty.cc
> > @@ -4274,75 +4274,6 @@ fhandler_pty_slave::close_pseudoconsole (tty *ttyp, DWORD force_switch_to)
> >      }
> >  }
> >  
> > -static bool
> > -has_ansi_escape_sequences (const WCHAR *env)
> > -{
> > -  /* Retrieve TERM name */
> > -  const char *term = NULL;
> > -  char term_str[260];
> > -  if (env)
> > -    {
> > -    for (const WCHAR *p = env; *p != L'\0'; p += wcslen (p) + 1)
> > -      if (swscanf (p, L"TERM=%236s", term_str) == 1)
> > -	{
> > -	  term = term_str;
> > -	  break;
> > -	}
> > -    }
> > -  else
> > -    term = getenv ("TERM");
> > -
> > -  if (!term)
> > -    return false;
> 
> So if `TERM` was unset (and I assume, with terminfo installed, also with
> `TERM=dumb`) this returned `false`, which...
> 
> > -
> > -  /* If cursor_home is not "\033[H", terminal is not supposed to
> > -     support ANSI escape sequences. */
> > -  char tinfo[260];
> > -  __small_sprintf (tinfo, "/usr/share/terminfo/%02x/%s", term[0], term);
> > -  path_conv path (tinfo);
> > -  WCHAR wtinfo[260];
> > -  path.get_wide_win32_path (wtinfo);
> > -  HANDLE h;
> > -  h = CreateFileW (wtinfo, GENERIC_READ, FILE_SHARE_READ,
> > -		   NULL, OPEN_EXISTING, 0, NULL);
> > -  if (h == NULL)
> > -    return false;
> > -  char terminfo[4096];
> > -  DWORD n;
> > -  ReadFile (h, terminfo, sizeof (terminfo), &n, 0);
> > -  CloseHandle (h);
> > -
> > -  int num_size = 2;
> > -  if (*(int16_t *)terminfo == 01036 /* MAGIC2 */)
> > -    num_size = 4;
> > -  const int name_pos = 12; /* Position of terminal name */
> > -  const int name_size = *(int16_t *) (terminfo + 2);
> > -  const int bool_count = *(int16_t *) (terminfo + 4);
> > -  const int num_count = *(int16_t *) (terminfo + 6);
> > -  const int str_count = *(int16_t *) (terminfo + 8);
> > -  const int str_size = *(int16_t *) (terminfo + 10);
> > -  const int cursor_home = 12; /* cursor_home entry index */
> > -  if (cursor_home >= str_count)
> > -    return false;
> > -  int str_idx_pos = name_pos + name_size + bool_count + num_size * num_count;
> > -  if (str_idx_pos & 1)
> > -    str_idx_pos ++;
> > -  const int16_t *str_idx = (int16_t *) (terminfo + str_idx_pos);
> > -  const char *str_table = (const char *) (str_idx + str_count);
> > -  if (str_idx + cursor_home >= (int16_t *) (terminfo + n))
> > -    return false;
> > -  if (str_idx[cursor_home] == -1)
> > -    return false;
> > -  const char *cursor_home_str = str_table + str_idx[cursor_home];
> > -  if (cursor_home_str >= str_table + str_size)
> > -    return false;
> > -  if (cursor_home_str >= terminfo + n)
> > -    return false;
> > -  if (strcmp (cursor_home_str, "\033[H") != 0)
> > -    return false;
> > -  return true;
> > -}
> > -
> >  bool
> >  fhandler_pty_slave::term_has_pcon_cap (const WCHAR *env)
> >  {
> > @@ -4355,10 +4286,6 @@ fhandler_pty_slave::term_has_pcon_cap (const WCHAR *env)
> >    int len;
> >    int wait_cnt = 0;
> >  
> > -  /* Check if terminal has ANSI escape sequence. */
> > -  if (!has_ansi_escape_sequences (env))
> > -    goto maybe_dumb;
> > -
> 
> ... immediately skipped the ANSI escape sequence handling. But now we no
> longer do that, trying to handle ANSI escape sequences even for `TERM`
> being unset, empty or `dumb`.
> 
> But I think we still want the ANSI sequences to be withheld for those
> quite common scenarios, and not send them and then fix them up via
> Backspaces.

OK. I have no objections to this point.

> Besides:
> 
> >    /* Check if terminal has CSI6n */
> >    WaitForSingleObject (input_mutex, mutex_timeout);
> >    /* Set pcon_activated and pcon_start so that the response
> > @@ -4410,7 +4337,8 @@ not_has_csi6n:
> >    get_ttyp ()->pcon_start = false;
> >    get_ttyp ()->pcon_activated = false;
> >    ReleaseMutex (input_mutex);
> > -maybe_dumb:
> > +  for (int i = 0; i < 4; i++)
> > +    WriteFile (get_output_handle (), "\b \b", 3, &n, NULL);
> 
> In the failure path, this now _always_ sends backspaces, even if the ANSI
> sequences were processed by the terminal?
> 
> Another writer can print legitimate text that this cleanup code would then
> erase.

Do you have any idea about this? Are you OK with simply leaving
the CSI 6n sequence on the screen instead of erasing it as before?

If we revive the TERM check, it may not be necessary to erase the
CSI 6n sequence.

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
