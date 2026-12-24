Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082211;
	b=y+0mA0StVzvQyB7Bj0puZHG5t/gukPkz5lml+TpcUGsL5uk4JM/1uYGD2dsV6sTiwHvw
	 SeeqPa3SN7Nun0NvMJ0KFXq33e1q/KOIguSkUIhY3CKeZ22KYGVKrsy8DfrzoEq8b1f/Q
	 POjitZ+6XJLMEPEtMQW7nCVURlv/Wyon0RhzrJI7LOrI6a7QHWPnLiu56QPpei0eZ1zhM
	 HsnKBnfKHZX75vviMmHNVDxKSDBr3mB4WWJ0FiWCTo+/0HatJ98HCY9/tVM2/LR+6x2rf
	 BAfYM0NgcgF1US9ZLx/tnq2oArwdCgEgiDDGY3hMeWTZRUSMsxmPjTDmyXH/F1i0kjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082211;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8xlhdHQu2FRkekJpXSE7QxonjFjzy21A9m+/QtaDiR4=;
	b=FwVkmskyFv8C+l+7oTTUFumBmVasW+/mfFRx/6uxShYNeHiFnKvaY+R9H/Xdr/DMaNYf
	 djZVVYCZT6OFkT2LvTGemKPr6RfjELVw1QuO3F/SKjtTKKPy3L3KgA3eDaHHkAAnAGLk/
	 vaziZ3MDBmrSkgJ9uJly1J5z1AqOPmkzhLBXH4q5D0MBj0ydXOhZOYx6R20Rgaw/cjjDI
	 zDC976cSfUX8dH4/xetuaMoJ4RcB0c3/G0YpayGk/ar8Ca1ZtZZkOXUZjt7ODn/gVwr2V
	 ZSMVQuqc7Bj72AwZWlN1iWda3IU+ellO3MBFxn7LLBll9SMUOvr03zmA8k/A9qiiP9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYfLu8dZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6558B606A338;
	Thu, 24 Dec 2026 03:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYfLu8dZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AC2E1F000DA;
	Thu, 24 Dec 2026 03:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082211;
	bh=8xlhdHQu2FRkekJpXSE7QxonjFjzy21A9m+/QtaDiR4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LYfLu8dZ1ECo1XjmzI5c8hG3f6csV/nj2HpzkQIVp7+vbnmXWWv4A3HtfG8+uDMWJ
	 mR0gLJMqwuDdULboCyh8j3pRQ64Kwi2IgwnwFHnkvLcE1Zw8EBiQ26TH9iYzZS0qe7
	 I47jRPMkyPgB9Lsbyo25y62wlkR3OTzqHgoVcSH2TQmsT1e/2sRfcCLri/JXKGVLf9
	 wQ8GWrcv6agCZKZGzWjnTSPq5YLoNMsYT9hWqwm2XYJiSFWQx3E0fY8R4bwdNi465W
	 0vn6nIMVArGOoOG9UUW+7OLPO7tUBkt5dAcLvtgkLhFaHgSI8DXYF7rGJo+e96z64T
	 IX5cqldmC3zlw==
Subject: Re: [PATCH net v2 6/9] sctp: only abort the partial delivery a
 FORWARD TSN skips
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 03:16:49 +0000
Message-ID: <179808220993.179043.14694238359773748466@kernel.org>
In-Reply-To: <20261221001551.3139473-7-austin.linux@gmail.com>
References: <20261221001551.3139473-7-austin.linux@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Association restart leaves a stale partial delivery in place,
  and this patch removes the FORWARD TSN path that used to clear it.

--

sctp: only abort the partial delivery a FORWARD TSN skips

The patch records which message partial delivery is working on: the TSN
of its first fragment, plus its stream, SSN and unordered flag.
sctp_report_fwdtsn() then aborts partial delivery only when the FORWARD
TSN reaches that first TSN, and sctp_ulpq_skip() covers an ordered
message that the FORWARD TSN names. While partial delivery is active,
whole messages reassembled from fragments now go to the partial
delivery lobby.

> diff --git a/net/sctp/stream_interleave.c b/net/sctp/stream_interleave.c
> index 762a8bdeecac9..b05ef8f894ed3 100644
> --- a/net/sctp/stream_interleave.c
> +++ b/net/sctp/stream_interleave.c
> @@ -1254,8 +1254,14 @@ static void sctp_report_fwdtsn(struct sctp_ulpq *ulpq, __u32 ftsn)
>  	sctp_tsnmap_skip(&ulpq->asoc->peer.tsn_map, ftsn);
>  	/* purge the fragmentation queue */
>  	sctp_ulpq_reasm_flushtsn(ulpq, ftsn);
> -	/* Abort any in progress partial delivery. */
> -	sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
> +	/* Only if this skips the message in partial delivery.  ftsn only
> +	 * moves over TSNs that were acked or abandoned, and the fragments
> +	 * of a message have consecutive TSNs, so reaching its first one is
> +	 * enough: a sender may have freed the rest without TSNs.
> +	 * sctp_ulpq_skip() catches the message being named past ftsn.
> +	 */
> +	if (TSN_lte(ulpq->pd_first_tsn, ftsn))
> +		sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
>  }

[Severity: Medium]
What happens to a partial delivery that is in progress when the peer
restarts the association?

The restart path is sctp_sf_do_dupcook_a() -> sctp_sf_do_assoc_update()
-> sctp_assoc_update(). In the asoc->state >= ESTABLISHED branch, it
resets the TSN map and the streams and flushes the ulpq:

net/sctp/associola.c:sctp_assoc_update() {
    ...
	if (!sctp_tsnmap_init(&asoc->peer.tsn_map, SCTP_TSN_MAP_INITIAL,
			      asoc->peer.i.initial_tsn, GFP_ATOMIC))
		return -ENOMEM;
    ...
		sctp_stream_clear(&asoc->stream);
    ...
		sctp_ulpq_flush(&asoc->ulpq);
    ...
}

sctp_ulpq_flush() frees lobby, reasm and reasm_uo, including the
remaining fragments of the message in partial delivery. It does not
touch ulpq->pd_mode or sp->pd_mode, and nothing on this path calls
abort_pd. The new pd_first_tsn, pd_sid and pd_ssn fields also keep
their old values.

Before this patch, any FORWARD TSN from the restarted peer called
sctp_ulpq_abort_pd() unconditionally and released that state. Now the
check compares pd_first_tsn, from the old TSN space, with an ftsn from
the new random initial TSN space. Can that check stay false for a long
time, up to about 2^31 TSNs?

The fallback in sctp_ulpq_skip() compares against the stale pd_ssn,
while sctp_stream_clear() has reset the inbound SSNs to 0, so it seems
unlikely to fire either.

If neither path fires, the association looks stuck in partial delivery
for a message whose fragments are gone:

  - sctp_ulpq_tail_event() sends every whole message to sp->pd_lobby.
    With frag_interleave off, messages from the other associations on
    the socket go there too, because sp->pd_mode is still incremented.

  - sctp_ulpq_partial_delivery() returns early because ulpq->pd_mode
    is set.

  - New fragmented messages pile up in reasm.

Would the queued data then stay charged to receive memory until rwnd
reaches zero, stalling this association and, on a one-to-many socket,
its siblings?

Could the restart branch of sctp_assoc_update() abort or clear partial
delivery? Alternatively, could it at least invalidate the pd_* tracking
state, so that the new TSN gate cannot block recovery?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221001551.3139473-1-austin.linux%40gmail.com
