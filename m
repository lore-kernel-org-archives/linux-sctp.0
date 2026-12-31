Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745419;
	b=VDArz0jtrbzqWIAnu4jgpCAqh+X0N6opt8E/KNvaw5PxBEgNSbRkPsPLy6BmC9wtelb3
	 zGnG3BxZ8sAONik0lGB0ED+Yb4NadJedpgbmkKGiceiV/yKVpDjyGlmG5qnfKHVVDf6Ab
	 Roy6DeDfjqzgPIeO2CYW/9AYbBtvNpw/y+6rkj2j7fUF1PEcfjXlkbxFFetzI+2RXS/3S
	 589WYQGko8nCx0HBr8W1/o1TmKdjSTEtfACBg1UoDjVRWSy9MTolYO7912h/SvyGZ6EiW
	 OYz1oDCW57+kvo+zMvWqj5vfJxdXbxxYYg3kr+2YkOd1Y2B4QEXXrQu+XApjjyijcPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745419;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=mJ76hz3I3MdxROXaVRPawI+sgjnLRQ0g++Dv47fUt0I=;
	b=DOefiEq93Q14vc8EvE4j5itwxPWX3kfMV3gYysGVVZ8ahd10ZK3A7DFQy35FgoEysJp+
	 6fH8jiqs8n6m7xdkQQu7FsJS4D18Z2e+AJ7njP2FyHtxyIPPjip0RGIoxg/rofjR58Jbs
	 M01ftE8Vl/QfsXOkw2YynMcUqucdoBV6UItatoBxW4Ocjc+1VksQgvM3WMfK2xGUC6ugq
	 V3KU0fublrG5XLcS1DuRhkX5ZuLt4G6H97Lg5o5aCBNwpZhaYP33G7Qt0KqLxBUi+wgfA
	 wAXmlMpcMGZO8bOJaORCjCeTmOBCaXPbkelSQvXM1jmfN0P5KJAzXm52NnlISY2LoLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e2+/8ACU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BAE606A69A;
	Thu, 31 Dec 2026 19:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2+/8ACU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42B9F1F000D4;
	Thu, 31 Dec 2026 19:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745419;
	bh=mJ76hz3I3MdxROXaVRPawI+sgjnLRQ0g++Dv47fUt0I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=e2+/8ACUxNlHlz2R/MyAORxf+bD5FvXY+i7SC4V9SaO9NVlURWGD9ffKYCcFllY1B
	 dNex8DEiO8W988mmyKiF4K1Ig/QkkpQjuntavE2MNBx+ctU9pnpcKJjLxU0ZjLZ+vT
	 uwaeE4Wop7TthaPSWuzH7KveGLruLKpkreC9KKho3n2R3MZJ9jLHs3P37DaaoojXCW
	 gWYfsipLaLttih7I0/Hs/CvZZnXiqbfLa8t1wEcvkITgG8hFAnnLtjrv7gcdblgu7m
	 d0bExfVas7CCdAh3z67YePX4lTElG8FnncWIrUB/mUSkGU6nTsYIAeyDa3JdOBDsU9
	 Jri+jQ9VjqB5w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CD62380820F;
	Thu, 31 Dec 2026 19:30:19 +0000 (UTC)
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
Subject: Re: [PATCH net] sctp: take the RCU read lock in
 sctp_bind_addr_state()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179874541778.4157065.17897720751998152405.git-patchwork-notify@kernel.org>
Date: Thu, 31 Dec 2026 19:30:17 +0000
References: <20261226235438.466890-1-austin.linux@gmail.com>
In-Reply-To: <20261226235438.466890-1-austin.linux@gmail.com>
To: Austin Schuh <austin.linux@gmail.com>
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 26 Dec 2026 15:54:38 -0800 you wrote:
> With CONFIG_PROVE_RCU_LIST, an ABORT that arrives while the application
> is using the socket can trigger this warning:
> 
>   WARNING: suspicious RCU usage
>   net/sctp/bind_addr.c:419 RCU-list traversed in non-reader section!!
>   1 lock held:
>    #0: (sk_lock-AF_INET){+.+.}-{0:0}, at: sctp_setsockopt
>   Call Trace:
>    sctp_bind_addr_state
>    sctp_sf_do_9_1_abort
>    sctp_do_sm
>    sctp_assoc_bh_rcv
>    sctp_backlog_rcv
>    __release_sock
>    release_sock
>    sctp_setsockopt
> 
> [...]

Here is the summary with links:
  - [net] sctp: take the RCU read lock in sctp_bind_addr_state()
    https://git.kernel.org/netdev/net/c/6682434097d7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


