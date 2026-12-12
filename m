Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797038113;
	b=LyKcxLND+r06M2YF3A6GYDPU2uPlafLUMsY46z7xpiI6G14YuOf055aO/FDLpyJiSmyK
	 p9hvi/vVmca/MZHlk8QkNM1lwYhaTyZeeJWPqQHJRO2cUZ9Q7JjCkbjvFj/vwbumbFjFS
	 P8oHp0j+Dy45581V/UMyCvq03QNZTrDnen1h5xCyWcy5+8Q/fsb0SjoxiJx6SJziWv4RX
	 brn/RrmebABG1PmYb3r05tHuKP3czfI5gDMGbxnbmVDham6/7gEgS+BOQGFr1NS0qXXqd
	 NXMSPjGYenV/5Dytf2kKcbmplR0wc96+T9OpSAObwHPgh1k1uynSi8/3aNfosMzl1dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038113;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=P2M/IGnLBJIiGX6Fdp3XXwkQJeI3f8hrykDT8++XGkY=;
	b=laugLC2YR4aAj+dd21TEHFb88E82GThlZigM4V84wAxVKtXMqzWw0A8zAm/UFXbH6i0q
	 RAA6i36tYpTSUmlJZCYtY+wuO+WB0JGktgyL6NCOjZUQLFW/+hULQTBOrKOQroHLvrDkJ
	 QR6DFpBKU9ELy0yglJmFR2R0nffmX/AoXl0nGERxjsqYAQbx/1XTQYP1k8QVwMWT6Tm9n
	 lqFd7uzj1lgolFBVFpMwq/YHRI86peJCjjFF19quj+GczqH5IKVivmfPVIKurihP9JbU0
	 Dmz2DPYbwnnLM9oOZ9rVRBWSVsgEpWaQPf03KSORgn2EiTD0crSiGOzVYT9v0zHoMLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7WrsPzV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4733606A325;
	Sat, 12 Dec 2026 01:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7WrsPzV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B274C1F00936;
	Sat, 12 Dec 2026 01:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797038113;
	bh=P2M/IGnLBJIiGX6Fdp3XXwkQJeI3f8hrykDT8++XGkY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=R7WrsPzVprbJLkOyDxVCSn9wvwVDCUdTqzVhSXuhYnAwsu2lp4adnG5TmPzX+TEaA
	 3BBLNTAS0oWiybNyqIH5vEXwjMLDAnTYvYt6pPLtFtF7LgoTWDXfygVcY+1TvtC1CT
	 HoNjYhc2UigCBVlryskesLyjtUu7pFUtYILPIxpCBS8GjMODIZVA4xznsODZj105x/
	 DB55wLPgfgGPjxVDkJ16sqAGxJpfq9Wq6Oq7VHCRmkoQK4+dJi/B7GztZrVrcWQARn
	 e4V09vLF2RHmTUiR+eQ8Wc4ZwLKl8wQvIH3r8q/oOMLae5WaIRB96z+8116Yhx6sYi
	 TZXyNO7/xlncw==
Subject: Re: [PATCH net v2] sctp: validate SACK gap-ack block ranges
From: netdev-bot+sashiko@kernel.org
To: shawnq1@163.com
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, linux-sctp@vger.kernel.org, netdev@vger.kernel.org
Date: Sat, 12 Dec 2026 01:15:12 +0000
Message-ID: <179703811223.3148.5590217191670744045@kernel.org>
In-Reply-To: <20261209122748.3833098-1-shawnq1@163.com>
References: <20261209122748.3833098-1-shawnq1@163.com>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 1 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] A peer can make the kernel read past a stack variable by
  sending one packet with a SACK followed by a SHUTDOWN.
- [Medium] sctp: sack_gap_ack_blocks placement inflates struct sctp_chunk
  slab size
- [Low] The patch adds a validated `gap_ack_blocks` parameter to
  sctp_check_transmitted(), but the SFR-CACC 'SACK contains gap acks'…
- [Low] sctp: commit message omits discovery method, RFC citation, and
  repeats subject

--

sctp: validate SACK gap-ack block ranges

This commit checks the Gap Ack Blocks of an incoming SACK in
sctp_sf_eat_sack_6_2(). If any block is malformed, the whole gap list is
ignored, but the cumulative TSN Ack and a_rwnd are still processed. The
validated count is stored in a new chunk->sack_gap_ack_blocks field and
passed to the outqueue consumers instead of num_gap_ack_blocks from the
SACK header.

> diff --git a/net/sctp/outqueue.c b/net/sctp/outqueue.c
> index 3dafa6e6cab3b..20acd7cdfc8c2 100644
> --- a/net/sctp/outqueue.c
> +++ b/net/sctp/outqueue.c

[ ... ]

> @@ -1275,8 +1278,8 @@ int sctp_outq_sack(struct sctp_outq *q, struct sctp_chunk *chunk)
>  	}
>  
>  	sack_ctsn = ntohl(sack->cum_tsn_ack);
> -	gap_ack_blocks = ntohs(sack->num_gap_ack_blocks);
> -	asoc->stats.gapcnt += gap_ack_blocks;
> +	gap_ack_blocks = chunk->sack_gap_ack_blocks;
> +	asoc->stats.gapcnt += ntohs(sack->num_gap_ack_blocks);

[Severity: Critical]
Can gap_ack_blocks be stale here when sctp_outq_sack() is reached from
SCTP_CMD_PROCESS_CTSN instead of from a real SACK?

Only sctp_sf_eat_sack_6_2() writes chunk->sack_gap_ack_blocks.
sctp_inq_pop() reuses the same struct sctp_chunk for every chunk in a
packet and for frag_list skbs. It resets some per-chunk fields, but not
the new one:

net/sctp/inqueue.c:sctp_inq_pop() {
    ...
		chunk->data_accepted = 0;
		chunk->pdiscard = 0;
		chunk->auth = 0;
		chunk->has_asconf = 0;
		chunk->end_of_packet = 0;
    ...
	chunk->subh.v = NULL; /* Subheader is no longer valid.  */
    ...
}

Suppose a peer sends one packet with a SACK carrying N valid gap blocks,
followed by a SHUTDOWN. sctp_sf_do_9_2_shutdown() queues
SCTP_CMD_PROCESS_CTSN (sctp_sf_do_9_2_shut_ctsn() does the same in
SHUTDOWN_RECEIVED). sctp_cmd_interpreter() then builds a header-only SACK
on the stack:

net/sctp/sm_sideeffect.c:sctp_cmd_interpreter() {
    ...
		case SCTP_CMD_PROCESS_CTSN:
			/* Dummy up a SACK for processing. */
			sackh.cum_tsn_ack = cmd->obj.be32;
			...
			sackh.num_gap_ack_blocks = 0;
			sackh.num_dup_tsns = 0;
			chunk->subh.sack_hdr = &sackh;
			sctp_add_cmd_sf(commands, SCTP_CMD_PROCESS_SACK,
					SCTP_CHUNK(chunk));
    ...
}

In that case sctp_outq_sack() gets gap_ack_blocks = N from the chunk,
while sack points at the 12-byte sackh on the stack.

Wouldn't every frags = (union sctp_sack_variable *)(sack + 1) access then
read past the end of sackh? That covers frags[gap_ack_blocks - 1].gab.end
for highest_tsn, sctp_acked() via sctp_check_transmitted(), the
sctp_mark_missing() pass and sctp_sack_update_unack_data().

The stack bytes read this way would be treated as gap ranges. They could
mark outstanding TSNs as tsn_gap_acked, lower outstanding_bytes and
flight_size, move highest_sacked, and trigger fast retransmit. With a
large N the read could also run past the end of the stack.

Before this patch, the PROCESS_CTSN path read num_gap_ack_blocks = 0 from
the dummy header. Could chunk->sack_gap_ack_blocks be cleared in the
PROCESS_CTSN case or in sctp_inq_pop()? Or could the count be tied to the
header that is actually being processed?

[ ... ]

> @@ -1481,7 +1487,7 @@ static void sctp_check_transmitted(struct sctp_outq *q,
>  		}
>  
>  		tsn = ntohl(tchunk->subh.data_hdr->tsn);
> -		if (sctp_acked(sack, tsn)) {
> +		if (sctp_acked(sack, gap_ack_blocks, tsn)) {

[Severity: Low]
This isn't a bug, but later in this same branch of
sctp_check_transmitted() the SFR-CACC check still uses the raw count from
the wire:

	if (sack->num_gap_ack_blocks &&
	    q->asoc->peer.primary_path->cacc.
	    changeover_active)
		transport->cacc.cacc_saw_newack
			= 1;

The matching reset in sctp_outq_sack() now uses the validated count:

	if (gap_ack_blocks)
		transport->cacc.cacc_saw_newack = 0;

When a malformed gap list is ignored, the reset is skipped, but
cacc_saw_newack can still be set to 1. I could not find a visible effect,
because sctp_mark_missing() is not called when gap_ack_blocks is 0.

Should this test also use the new gap_ack_blocks parameter, so that all
outqueue consumers see the validated count as the changelog describes?

[ ... ]

> diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> --- a/net/sctp/sm_statefuns.c
> +++ b/net/sctp/sm_statefuns.c
> @@ -3498,4 +3501,24 @@ enum sctp_disposition sctp_sf_eat_sack_6_2(struct net *net,
>  	}
>  
> +	/*
> +	 * The outqueue expects Gap Ack Blocks in ascending, non-overlapping
> +	 * order.  If the list cannot be used safely, ignore its gap information
> +	 * while still processing the cumulative TSN Ack and a_rwnd.
> +	 */
> +	frags = (union sctp_sack_variable *)(sackh + 1);
> +	num_blocks = ntohs(sackh->num_gap_ack_blocks);
> +	max_offset = asoc->next_tsn - ctsn - 1;
> +	for (i = 0; i < num_blocks; i++) {
> +		start = ntohs(frags[i].gab.start);
> +		end = ntohs(frags[i].gab.end);
> +		if (!start || start > end || end > max_offset ||
> +		    (i && start <= last_end))
> +			bad_gap_ack_blocks = true;
> +		last_end = end;
> +	}
> +	if (bad_gap_ack_blocks)
> +		num_blocks = 0;
> +	chunk->sack_gap_ack_blocks = num_blocks;
> +
>  	/* Return this SACK for further processing.  */
>  	sctp_add_cmd_sf(commands, SCTP_CMD_PROCESS_SACK, SCTP_CHUNK(chunk));
>
>

[Severity: Low]
The changelog still does not say how this problem was found.
Documentation/process/maintainer-netdev.rst asks that every netdev bug
fix state in plain English how the issue was discovered. There is no
Reported-by: or similar trailer here that would imply it. Was this
found by code inspection, by a fuzzer, or from a report against a
running system?

The commit body also still begins with a second copy of the subject
line. That looks like a leftover from turning the email into a
commit.

Neither the changelog nor the new comment in sctp_sf_eat_sack_6_2()
references the specification. The validation rejects blocks with a
zero Start, Start greater than End, overlapping or out-of-order
blocks, and blocks beyond the highest TSN sent. Could you cite the
relevant part of RFC 9260 Section 3.3.4 so it is clear which of these
rules come from the protocol and which only reflect assumptions made
in outqueue.c? As far as I can tell, both the discovery information
and an RFC reference were already requested during v1 review.

[ ... ]

> diff --git a/include/net/sctp/structs.h b/include/net/sctp/structs.h
> --- a/include/net/sctp/structs.h
> +++ b/include/net/sctp/structs.h
> @@ -599,4 +599,6 @@ struct sctp_chunk {
>  	struct sctp_chunkhdr *chunk_hdr;
>  	struct sctphdr *sctp_hdr;
> +	/* Gap Ack Blocks accepted for SACK processing. */
> +	__u16 sack_gap_ack_blocks;
>  
>  	/* This needs to be recoverable for SCTP_SEND_FAILED events. */

[Severity: Medium]
Placing the new __u16 between sctp_hdr and sinfo seems to cost more
than two bytes. On 64-bit, struct sctp_sndrcvinfo is 4-byte aligned
and currently starts at offset 112, right after the sctp_hdr pointer.
With sack_gap_ack_blocks in front of it, sinfo moves to offset 116,
and the following struct sctp_association *asoc pointer then needs
another 4 bytes of padding.

Unless I miscounted, sizeof(struct sctp_chunk) grows from 256 to 264
bytes. The trailing __u16 bitfield word (rtt_in_progress,
tsn_gap_acked, fast_retransmit, tsn_missing_report and the rest) is
also pushed from the fourth cacheline into a fifth one.

sctp_chunk_cachep is created in sctp_init() with SLAB_HWCACHE_ALIGN.
On machines with 64-byte cachelines every chunk object would therefore
be rounded up from 256 to 320 bytes. That cost applies to every DATA
and control chunk on both the transmit and receive paths.

In addition, sctp_set_owner_w() charges sizeof(struct sctp_chunk) to
sk_wmem_alloc, sk_wmem_queued and asoc->sndbuf_used for every
outbound DATA chunk, so the usable send buffer shrinks too.

There is already a 6-byte hole at the end of the structure after the
__u16 bitfields. Could the field go there instead, and could you
confirm the layout with pahole?

Alternatively, the count is only needed while one SACK is being
processed. Is it possible to avoid storing it in struct sctp_chunk at
all, for example by validating the gap list in sctp_outq_sack()
against the header it is handed? That would also tie the count to the
SACK header actually being processed.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209122748.3833098-1-shawnq1%40163.com
