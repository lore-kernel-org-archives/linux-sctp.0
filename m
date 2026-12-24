Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082212;
	b=xXjhNfvLPGwXhcdSHLUcna/awL+5rl+qFyUYoEJecO4xyC68Ry95x5kzMTlpjX+qoSsS
	 9KskiESh3ZVcgFM524wurbtVz75Poug93xmauS15VPQAaXVEFZdEeix31pjiypUat9L0O
	 qVHwLy02L52gsW0lW6oD5nvLejpMEoFgdcQ8JVI1duPv6gutPVIHHZHvr9FOnoPLW0TWQ
	 L7uOTt7MP5wN50v1I9tGTSpz3u3NAH5L4zGz0FXmXi21zXjmeQ+GFrrWF98YH0887+/CF
	 k8leaOgklHdWsLkQ77Gu3iXsE17aUImYgefBIs2KQuprNX4dqpMBx5ySMME1U4MBPlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082212;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oqcKQv2MVem06UgB9ORmkhvG82YGXO5Yi2g0HL4XE64=;
	b=kQRjHb68G8TdbaPwEElbGZ1gM6jUnKa/CsPQvwd+8CR5qpLt/GmT6F0w1OXYQ8YRWN6c
	 SliL1TijsKb4dMjIOpyxLFCfzlrsdaYe7b0ud4JNa2guYhgUuNS2pxUAYeYa8RxZ0kmM9
	 ernkn94TVctiT3PI1OSxKESsakaVhKgpTW7CoEA3RfjFjHiZxQvCIAXW7x7c/0Tb4vNQ6
	 PVi1eJg7TsX9yh6D/D/GITPuwOfnXEAYlnsW45nr02Nx+BU6ol7MKgW8ozuJxZWocTlQx
	 7VJTYTqQRA8IBgZRhx2B+ZTLPE2XXKBO90c7Px0qd17M9eVq/YWHjqvzKHXDiip9AmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViKU7uNY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD05606A691;
	Thu, 24 Dec 2026 03:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViKU7uNY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7C251F000DD;
	Thu, 24 Dec 2026 03:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082212;
	bh=oqcKQv2MVem06UgB9ORmkhvG82YGXO5Yi2g0HL4XE64=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ViKU7uNYvM4akP2hhEai3es0Z39n20nsbR3hj5RipvTmuz4KOfhagoYFhdPagaodo
	 z2mDlRtQaFVQ9VE3Nhaq/B7DjbfoXSOWXdv+mrogKaqlxzFWjpYHnBB44+enkaxY2G
	 /PXz86QIA/5Tbo6v2xPG09jhmrcmcCrwMeu0otBkm0ZF249DiBifJzTefIkbhKwOMW
	 qNHlj+x/C6Av0ViUfiHFH7WiWmFFKWZ126iZIrzQ+Pq+yZxPPLU80mZA+qesrupHSj
	 QDOBxZY6rbOdRSTj21+QlDSV2Ymy1HDLflppYnbbcVIX0fgwNr5xNUC7GFaqyh03rw
	 yopE74R6qIjWw==
Subject: Re: [PATCH net v2 9/9] selftests: net: sctp: feed the receiver exact
 chunk sequences
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 03:16:51 +0000
Message-ID: <179808221122.179043.17737226205161822249@kernel.org>
In-Reply-To: <20261221001551.3139473-10-austin.linux@gmail.com>
References: <20261221001551.3139473-10-austin.linux@gmail.com>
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

- [Low] The fwdtsn_names_ordered_pd case
  (tools/testing/selftests/net/sctp_inject.c, around lines 206-213) does…

--

selftests: net: sctp: feed the receiver exact chunk sequences

This adds sctp_inject, a scripted SCTP peer that sends exact chunk
sequences at the kernel's SCTP receiver over AF_PACKET on a veth. It adds
cases covering late and early fragments of skipped messages, FORWARD TSNs
next to or skipping a partial delivery, and partial delivery ordering. It
also adds CONFIG_PACKET to the net selftest config.

> diff --git a/tools/testing/selftests/net/sctp_inject.c b/tools/testing/selftests/net/sctp_inject.c
> new file mode 100644
> index 0000000000000..0da6d0f1faa7b
> --- /dev/null
> +++ b/tools/testing/selftests/net/sctp_inject.c

[ ... ]

> +	/* An RTX policy can abandon the first fragments of a message before
> +	 * the rest, so a FORWARD TSN can name it while its cumulative TSN
> +	 * is below fragments already handed over.
> +	 */
> +	{ .name = "fwdtsn_names_ordered_pd",
> +	  .steps = { S_DATA(0, F_B, 1, 0, FRAG), S_DATA(1, 0, 1, 0, FRAG),
> +		     S_FWD(0, 1, 0), S_DATA(2, F_B | F_E, 1, 1, LAST) },
> +	  .reads = { FRAG, FRAG, -LAST }, .pd_aborts = 1 },

[Severity: Low]
Does this case reach the naming path that its comment describes?

S_FWD(0, 1, 0) sends a cumulative TSN of PEER_TSN + 0. That is the TSN of
the first fragment handed over. TSN 0 starts partial delivery, and
sctp_ulpq_pd_track() stores it in ulpq->pd_first_tsn. So the cumulative
TSN is not below the fragments handed over. It reaches the first one.

sctp_sf_eat_fwd_tsn() queues SCTP_CMD_REPORT_FWDTSN before
SCTP_CMD_PROCESS_FWDTSN, so sctp_report_fwdtsn() runs first:

net/sctp/stream_interleave.c:sctp_report_fwdtsn() {
    ...
	if (TSN_lte(ulpq->pd_first_tsn, ftsn))
		sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
}

Since ftsn equals pd_first_tsn, this aborts partial delivery and clears
pd_mode. When sctp_handle_fwdtsn()->sctp_ulpq_skip() runs afterwards, the
naming check can no longer fire:

net/sctp/ulpqueue.c:sctp_ulpq_skip() {
    ...
	if (ulpq->pd_mode && !ulpq->pd_unordered && ulpq->pd_sid == sid &&
	    !SSN_lt(ssn, ulpq->pd_ssn))
		sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
    ...
}

As a result, this looks like an ordered copy of fwdtsn_reaches_pd_start.
It would still pass if the naming abort in sctp_ulpq_skip() were removed.
Only fwdtsn_names_pd_only, where the cumulative TSN is below pd_first_tsn,
seems to exercise that path.

The description for test_fwdtsn_names_ordered_pd() in sctp_inject.sh makes
the same claim:

    # The same when the FORWARD TSN names the message but stops below the
    # fragments handed over.

Could these comments be reworded to match what the sequence does? The
other option is to change the sequence so the cumulative TSN really stops
below pd_first_tsn.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221001551.3139473-1-austin.linux%40gmail.com
