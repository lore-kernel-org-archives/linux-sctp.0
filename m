Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477130;
	b=LY+7OJKEsFwanNP6xz511malgV1aLZjyX/qgmJSUZPESkCFwXWGzrj9QCYbZ7Zs+NK6n
	 52g6t/tw8UIRe0HzmEI3iL4V3ZozJ2BIVKSEb/s0oqOigGAC2unZaVdm5IBoxG9TSRqJY
	 msi2gPGd4e8Bnok2mvwciJLbANl9W6vfwCHrGPLh4FQ+tJk/GPkXvwilsrASkgHATY/qp
	 y6HoNRZ3fFf/WdOp+OhICPYsKupnO1g8ESp9PCKcyiCTEPX4qJKRy2NTago8H5/34bE6s
	 HmK5V5cOvPH6IJQkdAOjBcRK3L4FxqHP4Jyy96h80rb9+yTi1PsElF/lUGfdBgwu5jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477130;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UaUsYkxZfuvLErVtjhmuOW2rvdQ19rF26prOjEv+nWA=;
	b=y6bUFjJViNX9Kpm2bc8/c4Cx5D6RNzYY0/6I/Dog00bhF4LIpb2Tl9RT1YKIeE/5LCv5
	 dVILiMNV/DYOWLmts4BFwZbzLbW0vA9AL1Egytq+4yR3VH+UvhALVZGmxlghowBrAKOB9
	 NIy5wervbBTOsu6vnub2rdJVP+0cLOn/X4C91lPYp368yIFIQCdKC16Drbdy8WTH7w3gL
	 2gKCATchFxMJtyGhWtTETjCAfPfIlLmQ7nBaZOKCUhXevi2e1U0jvNtIRd5JMC3+uWq5G
	 jspv84zfBVy7oqZ/tGDZXd5EHYy+P1nid3mrhVg0fsXjWSTGfjOxG6A6Nw5S6QhWZXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRxyQmgH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA60606A32A;
	Thu, 17 Dec 2026 03:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRxyQmgH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 885561F01564;
	Thu, 17 Dec 2026 03:12:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477130;
	bh=UaUsYkxZfuvLErVtjhmuOW2rvdQ19rF26prOjEv+nWA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oRxyQmgHRAf4evhf0FzsXrcbF8+JjTbS2AbZxYbok/78nTSk5UbNeKgLnBPlQUmcU
	 HOtrd8GcjgDbu0JVGq4rbCVe3ybLqGiR4teCXDeCn/7QAIxnhfQM3NJUfCP+7Ccy4Y
	 0N/QiPoOTyOX/97rFmeUd25McCF09kE3zp4cx+oT1OX0ydiFNQC+zuzVTzok/OywQn
	 qdjhjROgKSdzQvYahatqkBoJMNvDLMGXQpb5KtACYU8mY95hPuM4QOJb192K7NiPgC
	 bZ9f1ghwBv/49r254fJIit2xGpyHPV7WkKMnrhnZ7mzLkV8p0HT3V+oF3u48n7yLae
	 LLrM+2xPFKLmg==
Subject: Re: [PATCH net 9/9] selftests: net: sctp: feed the receiver exact
 chunk sequences
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 03:12:09 +0000
Message-ID: <179747712908.3147.9691396540671715078@kernel.org>
In-Reply-To: <20261213211121.1036527-10-austin.linux@gmail.com>
References: <20261213211121.1036527-10-austin.linux@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] sctp_inject never ends the SCTP association it sets up.
- [Low] In tools/testing/selftests/net/sctp_inject.c, the
  late_unordered_idata case feeds the receiver an input that a sender…
- [Low] The comment above test_late_ordered_data in sctp_inject.sh (lines
  85-87) says a late fragment of a skipped message "must be dropped:…
- [Low] The comment on the unordered_skip_expires case in sctp_inject.c
  says the unordered skip is forgotten once the stream is 2^30 messages…
- [Low] drain() in sctp_inject.c (lines 481-482) prints "partial delivery
  aborted on stream %u" with sn_pdapi_event.pdapi_stream.

--

selftests: net: sctp: feed the receiver exact chunk sequences

This adds sctp_inject, a scripted SCTP peer. It does the handshake over
AF_PACKET on a veth, then sends exact DATA, I-DATA, FORWARD TSN and
I-FORWARD-TSN chunk sequences at a kernel SCTP receiver. The cases cover
late fragments of skipped messages, FORWARD TSNs beside or skipping a
partial delivery, and when partial delivery of DATA starts and ends.

> diff --git a/tools/testing/selftests/net/sctp_inject.c b/tools/testing/selftests/net/sctp_inject.c
> new file mode 100644
> index 0000000000000..bfc5109d31296
> --- /dev/null
> +++ b/tools/testing/selftests/net/sctp_inject.c
> @@ -0,0 +1,734 @@

[ ... ]

> +	/* Late fragments of a skipped unordered message must be dropped,
> +	 * not start a partial delivery that the next message joins.
> +	 */
> +	{ .name = "late_unordered_idata", .intl = true,
> +	  .steps = { S_IDATA(0, F_U | F_B, 1, 0, 0, FRAG),
> +		     S_IFWD(0, 1, 1, 0),
> +		     S_IDATA(2, F_U | F_B, 1, 0, 0, FRAG),
> +		     S_IDATA(3, F_U, 1, 0, 1, FRAG),
> +		     S_IDATA(1, F_U | F_B | F_E, 1, 1, 0, LAST) },
> +	  .reads = { FRAG, -LAST }, .pd_aborts = 1 },

[Severity: Low]
Can a sender that follows the spec produce the third step here?

S_IDATA(2, F_U | F_B, 1, 0, 0, FRAG) is a second first fragment for
unordered MID 0 on stream 1. That message already started with its first
fragment at TSN 0.

A message has exactly one first fragment, and it carries the lowest TSN of
the message. The sender assigns these in fragment order:

net/sctp/stream_interleave.c:sctp_chunk_assign_mid() {
    ...
		if (lchunk->chunk_hdr->flags & SCTP_DATA_FIRST_FRAG)
			hdr->ppid = lchunk->sinfo.sinfo_ppid;
		else
			hdr->fsn = htonl(cfsn++);
    ...
}

An I-FORWARD-TSN only names messages that have an abandoned TSN at or below
its new cumulative TSN. So a late first fragment of a skipped message can't
show up above that cumulative TSN.

The commit message describes the cases as orders "which a real sender and
a lossy link only produce by chance". The fourth step (TSN 3, FSN 1) is a
realistic late fragment.

The third step is the one that backs "not start a partial delivery that the
next message joins". It is a duplicate first fragment, not a reordering.

Could this step either be described as a robustness check against a
misbehaving peer, or be changed to a middle fragment (for example FSN 1 at
TSN 2 and FSN 2 at TSN 3)?

> +	/* A skipped unordered MID can be sent again 2^32 messages later,
> +	 * so the skip is forgotten once the stream is 2^30 messages past
> +	 * it, the shortest distance that does so.  MID 0 is then delivered,
> +	 * not dropped as a late fragment.
> +	 */
> +	{ .name = "unordered_skip_expires", .intl = true,
> +	  .steps = { S_IFWD(0, 1, 1, 0),
> +		     S_IDATA(1, F_U | F_B | F_E, 1, 1U << 30, 0, LAST),
> +		     S_IDATA(2, F_U | F_B | F_E, 1, 0, 0, LAST) },
> +	  .reads = { -LAST, -LAST } },

[Severity: Low]
Does this case test the lower edge of the window that the comment
describes?

It shows that the skip is gone at a distance of exactly 2^30. Nothing
checks that the skip is still remembered at any distance from 1 to
2^30 - 1. The kernel side is:

net/sctp/stream_interleave.c:sctp_skipped_idata() {
    ...
		if (mid - sin->skip_mid_uo - (1U << 30) < (1U << 30)) {
			sin->skip_valid_uo = 0;
			return false;
		}
    ...
}

Suppose that window shrank, for example so the skip is forgotten on the
first unordered MID other than skip_mid_uo. Both unordered_skip_expires and
late_unordered_idata would still pass.

late_unordered_idata sends its only other MID (MID 1 at TSN 1) after the
late MID 0 fragments. So no unordered traffic arrives between the skip and
the late fragments.

The commit message also says the cases cover "how long the skip is
remembered". Would adding a step with an intermediate unordered MID,
before a late fragment of the skipped one, cover that?

[ ... ]

> +/* Read everything the receiver has, then note what it sent the peer. */
> +static void drain(int rfd, struct reads *r)
> +{

[ ... ]

> +		if (msg.msg_flags & MSG_NOTIFICATION) {
> +			union sctp_notification *sn = (void *)buf;
> +
> +			if (sn->sn_header.sn_type ==
> +			    SCTP_PARTIAL_DELIVERY_EVENT) {
> +				printf("partial delivery aborted on stream %u\n",
> +				       sn->sn_pdapi_event.pdapi_stream);
> +				r->pd_aborts++;
> +			}
> +			continue;
> +		}

[Severity: Low]
Is the stream printed here right for the DATA cases?

For associations without interleaving, the notification is always built
with stream 0:

net/sctp/ulpqueue.c:sctp_ulpq_abort_pd() {
    ...
		ev = sctp_ulpevent_make_pdapi(ulpq->asoc,
					      SCTP_PARTIAL_DELIVERY_ABORTED,
					      0, 0, 0, gfp);
    ...
}

The following cases all run partial delivery on stream 1, yet they log
"partial delivery aborted on stream 0":

  late_ordered_data
  fwdtsn_skips_unordered_pd
  fwdtsn_reaches_unordered_pd
  fwdtsn_skips_ordered_pd
  fwdtsn_names_ordered_pd

The hard-coded 0 in sctp_ulpq_abort_pd() predates this patch, but the
message here is new.

Also, every SCTP_PARTIAL_DELIVERY_EVENT is counted as an abort, and
neither pdapi_stream nor pdapi_indication is checked.

In the I-DATA cases, sctp_intl_stream_abort_pd() does pass the real sid.
Should those cases check that the abort is for the expected stream?

[ ... ]

> +int main(int argc, char **argv)
> +{

[ ... ]

> +	ok = check_reads(&r);
> +	if (aborts)
> +		ok = false;
> +	if (r.pd_aborts != t->pd_aborts) {
> +		printf("%d partial delivery aborts, expected %d\n",
> +		       r.pd_aborts, t->pd_aborts);
> +		ok = false;
> +	}
> +	return ok ? KSFT_PASS : KSFT_FAIL;
> +}

[Severity: Medium]
After each passing case, does this leave the association, its socket and
SRV_NS alive for several minutes?

main() returns while the association is still ESTABLISHED. rfd has no
SO_LINGER with a zero linger time, and the scripted peer never sends an
ABORT. On exit, sctp_close() only aborts in these cases:

net/sctp/socket.c:sctp_close() {
    ...
		if (data_was_unread || !skb_queue_empty(&asoc->ulpq.lobby) ||
		    !skb_queue_empty(&asoc->ulpq.reasm) ||
		    !skb_queue_empty(&asoc->ulpq.reasm_uo) ||
		    (sock_flag(sk, SOCK_LINGER) && !sk->sk_lingertime)) {
			...
			sctp_primitive_ABORT(net, asoc, chunk);
		} else
			sctp_primitive_SHUTDOWN(net, asoc, NULL);
    ...
}

In a passing case drain() has read everything and every message is
complete, so sctp_close() takes the SHUTDOWN branch. The peer side has no
address and its AF_PACKET socket is gone, so no SHUTDOWN ACK ever arrives.

The association then stays in SHUTDOWN_SENT, with T2 retransmitting, until
the T5 guard timer fires at 5 * rto_max (300 seconds by default).

Until then it keeps the closed socket alive. That socket holds a reference
on SRV_NS after cleanup_all_ns has deleted its name, and it also pins the
sctp module.

run_helper() creates a fresh namespace pair for each case. A full run can
therefore leave up to 17 namespaces and associations behind.

Would either of these avoid it?

  - set SO_LINGER with l_onoff = 1 and l_linger = 0 on the socket in
    receiver_socket()
  - have the peer send an ABORT with srv_tag before main() returns

> diff --git a/tools/testing/selftests/net/sctp_inject.sh b/tools/testing/selftests/net/sctp_inject.sh
> new file mode 100755
> index 0000000000000..393e667fa4865
> --- /dev/null
> +++ b/tools/testing/selftests/net/sctp_inject.sh
> @@ -0,0 +1,210 @@

[ ... ]

> +# A fragment of a skipped message can arrive after the FORWARD TSN that
> +# skips it. It must be dropped: neither taken as a protocol violation,
> +# nor held, nor started as a partial delivery.
> +test_late_ordered_data()
> +{
> +	run_helper late_ordered_data "late fragment of a skipped message"
> +}

[Severity: Low]
Can late_ordered_data and late_ordered_idata actually see "nor held, nor
started as a partial delivery"?

In both cases the late chunk is a middle fragment:

	S_DATA(2, 0, 1, 0, FRAG)
	S_IDATA(2, 0, 1, 0, 2, FRAG)

A middle fragment can't start a partial delivery.

Suppose the fragment were held in the reassembly queue instead of dropped.
The later chunks are whole messages: TSN 1 on stream 0, and TSN 3 at
SSN/MID 1 on stream 1. The FORWARD TSN has already made SSN/MID 1 the next
one expected on stream 1. So the reads would still be { FRAG, -LAST, -LAST }
with one partial delivery abort.

note_chunks() only counts ABORT chunks and never looks at the a_rwnd in
the SACKs. So a held fragment isn't visible there either.

If the drop in sctp_eat_data() regressed, so that it only suppressed the
SSN/MID protocol violation and still queued the chunk, wouldn't both cases
still pass?

The second late chunk of late_unordered_idata,
S_IDATA(3, F_U, 1, 0, 1, FRAG), is also a middle fragment and has the same
gap.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213211121.1036527-1-austin.linux%40gmail.com
