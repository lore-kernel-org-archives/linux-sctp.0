Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082210;
	b=RWsAm0aDIKzdrq1A/5/Wr/Oy7jHEqKVW1B4OjfYeF7xb3+zFFzddl1oAuCY3ToT/lZA2
	 RL40bxn1QDo/1CtUwScE9rgGSZCPDWO2EQStZYlvKCBKNWLrUHu1s5Yv1eCu4Y+2APp6U
	 oWEWgpEQr+LpwrCzMxbXgoFiWlBcTkh4TGU1oLiUmLHRpEXKFR1QlfxmT1eL7BGLjNz4J
	 6Z83gkUnkqZWKmxHBAklKIVKVIXjUqK93n871bQIbxPRqSUy2frFwHQP5mca7OH/OLhAt
	 Rss/B+nlBho1b66VHIkxZt1hlN9Yj9ndbviYHsbiQOxlbzfHD8bEhgRhbgTdHyh2Pfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082210;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lt3UN1Z/geQSF/XiG4/QO3JFiebPdQYMM2zRAkUThXg=;
	b=NvgDBVW6xK+50K3IDPP075laRBH1G0+Vig95R6zdPFnYqQqx5m9WTeIXsni8uAHD+C7U
	 978rkHOEWMbjSJjLG1cVCrz5fAMiJcL7QUgrXL1mPHPowLR8RcjzX/sedZHI0iWHY0RTK
	 hWCqZM/3r63bVEM9p6vFoEK8z73f9/GTwDRLLGqHoUh3k5bOkdNDZtmE5mgJNq3RAwp/9
	 yhZeyP4ML0HIaz+v3jswNfJ8xzjp7tPw43Kx7R39s4RegKS59ZV9BjNUP1B11zxMPhWJw
	 g3m9WAiDkDYWRvED72lp6pfCOr/bWIb52ZOXdbjjIm5t++p++Td1IhQhhb08pP8iD5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khOGNQ+q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBED606A31F;
	Thu, 24 Dec 2026 03:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khOGNQ+q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02AA71F000D9;
	Thu, 24 Dec 2026 03:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082209;
	bh=lt3UN1Z/geQSF/XiG4/QO3JFiebPdQYMM2zRAkUThXg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=khOGNQ+qykU/fgHK3droKbBLH9clOtth5zcdj6onZbyaTbrbauIr1WFXIT/RbPOCm
	 SN8H6HmSaRAOstdO8mKZRWfmugWTiQHGj5/bLAjuN97Cq0V4kHrk5EmCQ1JTALXhxy
	 z4Xc+ulrGCsVlFfcrpyhXwABfbmnDpu8QMEuVjOV8ZNpsfltgMxRhNy6CbbaCoqNXp
	 cHUHid1zzqjhd3NYkjqVSLxrTFwg70pOctrCdrktKajvEPxQXssVK5x/G00MtrExxR
	 aA+fdaUTzg3NAw3eSka27fFVtLmwrzgwmqPlUdxDlNbfqr1DcHWWmo62diefwcgXKT
	 ZssgiePHML99A==
Subject: Re: [PATCH net v2 3/9] sctp: drop late fragments of skipped messages
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 03:16:48 +0000
Message-ID: <179808220852.179043.5913782065250200060@kernel.org>
In-Reply-To: <20261221001551.3139473-4-austin.linux@gmail.com>
References: <20261221001551.3139473-4-austin.linux@gmail.com>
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

- [Low] The comment this patch adds to struct sctp_stream_in
  (include/net/sctp/structs.h:1429) reads "The last messages a FORWARD…

--

sctp: drop late fragments of skipped messages

This patch records, per inbound stream, which message a FORWARD TSN
skipped. Late fragments of that message are then acked and dropped
instead of aborting the association or being merged into the next
message. For DATA it also flushes ordered fragments in the reassembly
queue that are below the next expected SSN once a FORWARD TSN has been
processed.

Closes: https://lore.kernel.org/all/20261026052706.187296-1-tim.budding@gmail.com/

> diff --git a/include/net/sctp/structs.h b/include/net/sctp/structs.h
> index b21f23b736fd2..fd00a92d5fc22 100644
> --- a/include/net/sctp/structs.h
> +++ b/include/net/sctp/structs.h
> @@ -1426,6 +1426,11 @@ struct sctp_stream_in {
>  	__u32 fsn_uo;
>  	char pd_mode;
>  	char pd_mode_uo;
> +	/* The last messages a FORWARD TSN skipped, if skip_valid says so. */

[Severity: Low]
This isn't a bug, but is "last" the right word for skip_mid_uo?

In sctp_intl_skip(), the unordered skip is only written when the new MID
is higher than the stored one:

	if (flags & SCTP_FTSN_U_BIT) {
		if (!sin->skip_valid_uo || MID_lt(sin->skip_mid_uo, mid)) {
			sin->skip_mid_uo = mid;
			sin->skip_valid_uo = 1;
		}

If a later I-FORWARD-TSN names an older unordered MID, skip_mid_uo keeps
the newer one. So the field holds the highest unordered MID skipped so
far, not the one the most recent FORWARD TSN skipped. The commit message
and the unordered_skip_highest selftest both describe it as the highest
skip.

sctp_skipped_idata() compares late unordered I-DATA fragments against
this one value only:

	return sin->skip_mid_uo == mid;

A reader who takes "last" to mean "most recent" could misjudge which
fragments get dropped.

The ordered skip_mid only ever moves forward, because sctp_ulpq_skip()
and sctp_intl_skip() return early for old SSNs and MIDs. That means
"highest" is accurate for both fields. Would "The highest messages a
FORWARD TSN skipped" be clearer here?

> +	char skip_valid;
> +	char skip_valid_uo;
> +	__u32 skip_mid;
> +	__u32 skip_mid_uo;
>  };
>  
>  struct sctp_stream {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221001551.3139473-1-austin.linux%40gmail.com
