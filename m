Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868020;
	b=IIkMXm/mcY3Ff9PDjxw7SMxmkaiPWiMgKP7gutalkI2hE++bpxJHeor3pugkBBmfMlSD
	 vn9b+y7vdmgNaZUpRbGgSb/jqyohF7KUNcLZCkhKXrER4myI2iUdF8SpxPMCxgg4N+UKU
	 JUD+NKXb1qLil9mMtVssXlq5/AgHP5zZY8PB1FPpgSisKLFkEoCQENkDrN2XVnVMQYu5k
	 seiVmFTbbs20RYIzG5rkBVWiSlFDpMsPfyXpbhjbJ9R7yB+AZ14ksnOi44l0I/4F/I/uA
	 8/N1nEleumSqqmcizEAgibji645nPP8URgVOYKQEnUK4hwpV8AEyZSPk9s/QciRq5hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868020;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=1vGUZlPQsoe8o2h8kLu5dBVzWzF6aIPy4wXYo0lb+Qs=;
	b=vYtabEpOU6Kpocvt7/jIEod9d+Vcj2oHKKxFV3HmJhT/OZv7QDarMhSd0At08hC3kwqT
	 MAYkkgDpJIqhRMbUOWI7IoVSxAkSldLAe7k6oa6INJow6xgLRU0VqdR499YMijZzAYMJx
	 gaJqDThfk423Rei3fefwnuHg5oxRGZMMjJpoynEyRjSdMLBbvT3t6UZJqqgOLqBrc/Vrd
	 9XtOTts8evp5qRU+FmBlQFudU6uhDhn6aupEMxHfBk0se4wdmFe9wmU+krvWMujXo4LU9
	 s+CxLzQ+WmA2mDd+YTh24Ujw9s1cuwaC/aOBMFr97B3r+pVlb0ne5BGPLhNlhcjpM9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQG3hqc5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D75D606A33E;
	Thu, 10 Dec 2026 02:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQG3hqc5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E141B1F00A13;
	Thu, 10 Dec 2026 02:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868019;
	bh=1vGUZlPQsoe8o2h8kLu5dBVzWzF6aIPy4wXYo0lb+Qs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=OQG3hqc5z3Ew9Y79yFy3+xjZ01rAy4S09UhIwDMU7MhuYNUwhJoODUxQS+Jg3QXWo
	 FsQglUV5c+zcLQ+ND180B5fVjNoHzetdWgNVYKpI4IubbalaZCffO/Dfq2q4KZjBm9
	 vm44SeR7cv/Kw18PPMUnRtVYh2o74W4TV0I0QDbBxApnvflFj1VQ0PLGwPkDKX5xC1
	 cpfFcDQkixVCruCOn+hzM9H7r6WYwg4iqeM1zw7P+7gsJFzNKp4Ab5kGGXb6dXemsZ
	 Fvn/3GupxY+0LYjH62cYJuei6OAUe8nHbRlXewQZCL3B2kJEmi1whSgZTh3stu7Mvl
	 gxsOfiAJS3ZlA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BA7380AA52;
	Thu, 10 Dec 2026 02:00:19 +0000 (UTC)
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
Subject: Re: [PATCH net] sctp: use GFP_ATOMIC for ASCONF primitives
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686801839.2759726.9716642147563167835.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:00:18 +0000
References: <179634185399.673697.10672277502364413487@skku.edu>
In-Reply-To: <179634185399.673697.10672277502364413487@skku.edu>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, micchie@sfc.wide.ad.jp, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 14:10:37 +0900 you wrote:
> The auto-ASCONF address work queue invokes sctp_primitive_ASCONF() from its
> timer while holding the address work queue and socket spinlocks.  The
> generated primitive wrapper passes GFP_KERNEL to sctp_do_sm(), so transmit
> allocation can enter reclaim from softirq context:
> 
>   BUG: sleeping function called from invalid context at
>     include/linux/sched/mm.h:322
>   Call Trace:
>    <IRQ>
>    __alloc_skb (net/core/skbuff.c:705)
>    sctp_packet_transmit (net/sctp/output.c:604)
>    sctp_outq_flush (net/sctp/outqueue.c:1177 net/sctp/outqueue.c:1225)
>    sctp_do_sm (net/sctp/sm_sideeffect.c:1826 net/sctp/sm_sideeffect.c:1211)
>    sctp_primitive_ASCONF (net/sctp/primitive.c:198)
>    sctp_send_asconf_add_ip (net/sctp/socket.c:695)
>    sctp_addr_wq_timeout_handler (net/sctp/protocol.c:648)
> 
> [...]

Here is the summary with links:
  - [net] sctp: use GFP_ATOMIC for ASCONF primitives
    https://git.kernel.org/netdev/net/c/c6200c8035ef

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


