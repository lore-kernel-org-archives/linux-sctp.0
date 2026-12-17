Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477127;
	b=LBGEjqdoQXlFYghto7FNn6S5+1wLOizAwMd+Nvl+22H/1o2uYpny+dbccOTn+bA8MWAz
	 8PLaxcQ9U8oVxgDP8hxRlnEEohZxfnnFsWoKw7NLH1AdUjtNqCW3OHYo6utjdqFiYgzc4
	 yXQg6p/vfXN92qy11x5rzBY/8Qy83Rt/s4A4RShKnxYgSB+gjlPuuKDwQu9HF8p2GXkIK
	 cwpVO1yyQV0UqgTkwkc+G4vx1wswLFEiLsS6DSuGlWg++SpjmhpfOAbbkNJELZR1I7Uh/
	 gnBRBq7I5bfU7Y813WABnR0DVnT3iH47jKt4iGuegH7B7n+7LLUjd/I36GKrRAoLPcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477127;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nobHESXtWPpnkUmIT7RU8DO9jRypHWJ2LVHzK6GeV1k=;
	b=JAUGc1MWgindMyxp3f3DkXwVEyn0n6sbyCTaWlvVZBwY6vXzYwngByG/naTxdSOdFV7+
	 pvS4pFYwgBcZSaPuBpUtYkeItO/qdHdHVF3WKjSwCUS0hmJElRK9ys27b7TkxJTzgIPUR
	 caVCKvR7ZZ/yTw5rwKpDYk1PIAF4GeXEQTi8cRDeBXBADbystL1wiskEND37S6rYjF2UH
	 3f5iOsCVhhKy16TSY8eDGG8hEy2GnLgwhEwAm3js5d9slHiRu/NagUgLUqhG2V+mU+9/n
	 h0vHWQHeJGJ4rybDeLaNisVWeE/HZ+Ds530KbALfmz8JUPG5VocjQPa+dpQbHf+D/JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hE8RaEfL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA97A606A69D;
	Thu, 17 Dec 2026 03:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hE8RaEfL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDCF91F0156D;
	Thu, 17 Dec 2026 03:12:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477127;
	bh=nobHESXtWPpnkUmIT7RU8DO9jRypHWJ2LVHzK6GeV1k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hE8RaEfLDZ1swH150dh8bmdlk4i4vnPC5StLtEulNiCHvR7PK4UrNWhd+hh9PCqij
	 sLXPc0laSyZMSgeELCha1xVh25sQbarDk9vuEhHS3c7s67y9/bAdntQylhG9GTAFs6
	 rgndg5spgTUU4zH+JkG5D2eODhHzWGeYbyOeSaktf6xS2pEIxNfbi5yGgsUx8NmC7r
	 SU3kgTw/j4MIvIpzHrk6+qgxWV+zOeIS6Lj9/9mI3sshGITfn8nj0jWTuRi4912Je+
	 mPzewI3HJHHQ+vjKSvE5jfh9dl4ktc2AjFGzhPEiN3hx9YNHLBCAiqq1UAxnPiVWhH
	 67W3Z5yoz36bA==
Subject: Re: [PATCH net 7/9] selftests: net: sctp: test an expired message
 that was only partly sent
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 03:12:06 +0000
Message-ID: <179747712633.3147.1433327714192149334@kernel.org>
In-Reply-To: <20261213211121.1036527-8-austin.linux@gmail.com>
References: <20261213211121.1036527-8-austin.linux@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] Comments in tools/testing/selftests/net/sctp_ifwdtsn.c describe
  the timing of the new cases incorrectly.
- [Low] This patch adds unsent_tail_data and unsent_tail_long_data with
  `.no_intl = true`.

--

selftests: net: sctp: test an expired message that was only partly sent

This adds cases to sctp_ifwdtsn where a PR-SCTP message's lifetime runs
out after its first fragments were sent and acked, while the rest are
still queued. The sender must skip the message with a FORWARD TSN, in
several steps for the long cases. The client also checks that its
SCTP_SEND_FAILED events report the fragments it never sent as unsent;
the _data variants use DATA instead of I-DATA.

> diff --git a/tools/testing/selftests/net/sctp_ifwdtsn.c b/tools/testing/selftests/net/sctp_ifwdtsn.c
> index 23ae508d8523c..dea6eaa2a4496 100644
> --- a/tools/testing/selftests/net/sctp_ifwdtsn.c
> +++ b/tools/testing/selftests/net/sctp_ifwdtsn.c
> @@ -13,6 +13,13 @@
>   *           the nft rule drops (part of) it, so it gets abandoned
>   *   marker: short ordered message on stream 0
>   *
> + * The unsent_tail tests instead send one PR-SCTP message on stream 1 with
> + * a lifetime that runs out while the client still has most of it queued,
> + * then an ordered marker on stream 1. The client has to report the
> + * fragments it never sent as unsent. In the unsent_tail_long tests the
> + * message has more fragments than the server's TSN map can hold, so it
> + * takes more than one FORWARD TSN to skip.
> + *

[Severity: Low]
This isn't a bug, but does this paragraph match what main() sends for the
unsent_tail cases?

Before the PR-SCTP message, main() sends a warmup on stream 0. After it,
main() still sends the marker on stream 0, and got_all() requires that
marker:

    send_msg(cfd, 0, false, WARMUP, sizeof(WARMUP), 0);
    ...
    send_msg(cfd, 0, false, MARKER, sizeof(MARKER), 0);

The headers of both files also still describe only I-FORWARD-TSN with
interleaving.

sctp_ifwdtsn.c:

 * Helper for sctp_ifwdtsn.sh: I-FORWARD-TSN handling with SCTP user message
 * interleaving (RFC 8260) and partial reliability (RFC 3758).

sctp_ifwdtsn.sh:

# SCTP I-FORWARD-TSN handling with user message interleaving (RFC 8260).

With .no_intl set, sctp_socket() skips SCTP_FRAGMENT_INTERLEAVE and
SCTP_INTERLEAVING_SUPPORTED. That means unsent_tail_data and
unsent_tail_long_data negotiate plain DATA and FORWARD TSN (RFC 3758):

	if (!t->no_intl) {
		val = 2;
		setopt(fd, SCTP_FRAGMENT_INTERLEAVE, &val, sizeof(val),
		       "SCTP_FRAGMENT_INTERLEAVE");
		set_assoc_opt(fd, SCTP_INTERLEAVING_SUPPORTED, 1,
			      "SCTP_INTERLEAVING_SUPPORTED");
	}

Should the headers mention the DATA cases and the stream 0 warmup and
marker? Neither header changes later in the series.

[ ... ]

> @@ -179,8 +217,12 @@ static int sctp_socket(void)
>  	return fd;
>  }
>  
> +/* @pr: 0 for a reliable message, else the PR-SCTP policy, with a lifetime
> + * of UNSENT_TTL for SCTP_PR_SCTP_TTL and one retransmission for
> + * SCTP_PR_SCTP_RTX.
> + */
>  static void send_msg(int fd, int sid, bool uo, const void *buf, size_t len,
> -		     bool pr)
> +		     int pr)
>  {

[ ... ]

> @@ -207,18 +249,15 @@ static void send_msg(int fd, int sid, bool uo, const void *buf, size_t len,

[ ... ]

> -		pi->pr_policy = SCTP_PR_SCTP_RTX;
> -		pi->pr_value = 1;
> +		pi->pr_policy = pr;
> +		pi->pr_value = pr == SCTP_PR_SCTP_TTL ?
> +			       (t->ttl ?: UNSENT_TTL) : 1;
>  	}

[Severity: Low]
This isn't a bug, but the comment above send_msg() says SCTP_PR_SCTP_TTL
messages get "a lifetime of UNSENT_TTL". The code takes t->ttl first.
So unsent_tail_long and unsent_tail_long_data, which set
.ttl = UNSENT_LONG_TTL, send with a 700 ms lifetime, not 30 ms.

The ttl field comment in struct test ("PR-SCTP lifetime if not
UNSENT_TTL") gets this right. Could the send_msg() comment say the same?

The new rto field comment in struct test has a similar gap:

	int rto;		/* RTO.Initial and RTO.Min if not 300 ms */

sctp_socket() also overrides RTO.Max, and the comment doesn't mention it:

	if (t->rto) {
		rto.srto_initial = t->rto;
		rto.srto_min = t->rto;
		rto.srto_max = 2 * t->rto;
	}

The send_msg() comment is still wrong at the end of the series. "selftests:
net: sctp: test RTT measurement after the timed chunk is abandoned" adds
SCTP_PR_SCTP_PRIO to it, but it still says "a lifetime of UNSENT_TTL for
SCTP_PR_SCTP_TTL".

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213211121.1036527-1-austin.linux%40gmail.com
