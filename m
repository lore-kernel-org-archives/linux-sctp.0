Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798070408;
	b=13c6ZbPsmdYdiFqnFjdx8SmqHZiG2SqhAdqLycY6Qg4TmBUqOIKCfrCSLo+kNuJ/m+Jm
	 2pZinEbvkoiMkwNv8T1T1YEXMYraYyUWZpyhTTVUVJamyYAsUNcOBKZ0Xpgx7oSA9gGjk
	 45UOrBubYRh4ix1gKvWblP2P/sGcpFTWdGENn1LLIh4VFH5dj17b8tG+nPjlJN0F/oEIO
	 dbVbTdMP4EUblkmwej433xBV5RO2WAh2LQCp/Uxfb6VX/wbtm52qrMTg3CBxUrybf9k75
	 i13dOmGBFiLWYIq4VYHCpyhw42Sgkr2aqssccrPeW0eQG6PU8cxs8ewU8ru4KjhWApA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=R4M93Ihvmpy/Fj4DrT4IiGQzrJ/btMlI/fJ1T/nTe3w=;
	b=YR8Tl/Z8cIvFK9CwvXseOPQRPhYm8RpaerzHGces15Efs9FlLktsrStvSuSdNKODQ8OZ
	 bGRgx6eLtMj4tW7lwokvdbM5sk3GHyRptbz6HV+GoNWVme8+hFYatrjO8V0a2395HwzIS
	 48VlVyQAz10TSoitvRIt/3oDRjHPILZJ7Zu8BXve6+BECn+qCUPwcNrXmwQgNH7ELaX/d
	 FbOSNthL1eJsXaXK7lqmeGEfcN5oHrZbvy5fuFjWKWuhsPZncsW5W5sch9bZsNgt2sg+0
	 9B7VoIqDRMImGWAtENMycczJfUqFVUl3jpPERf7YD4r9NZhv/wT4kl1VbxBigRkBECg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvCU1Sdc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0403606A338;
	Thu, 24 Dec 2026 00:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvCU1Sdc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCD181F000DC;
	Thu, 24 Dec 2026 00:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798070407;
	bh=R4M93Ihvmpy/Fj4DrT4IiGQzrJ/btMlI/fJ1T/nTe3w=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EvCU1SdcH99eaPPYY6CQBahROe9LHs4KRPYi5HJGHM4KGfjGwIg+tv47sHr/Q6Yjl
	 eXhBxu1VPPiVnrb29qtHayGFay5BcIi+MKwX9zw4g00bOEJsCJtqk4fRQYWQfTsDX1
	 8Fjxkg+0ErUBqBsEAPtZCPtDiKa1wtGhlYy585HAOnzkGPQmj/2ls38FyBzRNqhIiR
	 UzJGE7A8sRlLC5cgvW3Pj/NdO6NEae0p3NDQ4X2A21F0WMq1zRvDbSRJlq/ikqo92K
	 PgTNhhNPOmKj7x1FNZyHIA6vnekNClIAsi1BIwiLslFFcw/Ku2DP/ouTkfhVwaAjaD
	 kBCYmLS/3ln3Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC443808236;
	Thu, 24 Dec 2026 00:00:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] sctp: clear stale outbound stream state on shrink
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179807040625.2054038.6091436031619702819.git-patchwork-notify@kernel.org>
Date: Thu, 24 Dec 2026 00:00:06 +0000
References: <20261219191600.90451-1-xy@heapracer.io>
In-Reply-To: <20261219191600.90451-1-xy@heapracer.io>
To: Xin Yi Hsu <xy@heapracer.io>
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, kent.overstreet@gmail.com, bronzed_45_vested@icloud.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 19:16:00 +0000 you wrote:
> When outbound streams are shrunk in sctp_stream_outq_migrate() -- either
> when INIT-ACK clamps the negotiated stream count in sctp_stream_init()
> or when a denied ADD_OUT_STREAMS request is rolled back in
> sctp_process_strreset_resp() -- two pieces of stale per-stream state
> remain behind:
> 
> 1. Since commit 2075e50caf5e ("sctp: convert to genradix"), shrinking
>    stream->outcnt no longer frees or zeroes the removed struct
>    sctp_stream_out slots.  Slots previously marked SCTP_STREAM_OPEN
>    during initial setup retain state == SCTP_STREAM_OPEN as well as any
>    mid/mid_uo sequence numbers (affecting both standard DATA and
>    interleaved I-DATA streams).  A subsequent ADD_OUT_STREAMS re-exposes
>    those slots as already open before the peer confirms the request,
>    allowing DATA chunks to be transmitted on unconfirmed streams and,
>    for non-interleaved associations (!peer.intl_capable), setting
>    stream->out_curr to one of those streams when a fragmented message
>    is partially transmitted.
> 
> [...]

Here is the summary with links:
  - [net] sctp: clear stale outbound stream state on shrink
    https://git.kernel.org/netdev/net/c/4fce10a18a46

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


