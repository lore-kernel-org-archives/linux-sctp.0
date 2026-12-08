Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698216;
	b=fHZ0pWL0xKDfsDtDyIRLJ4T0nPhs02KhbcDL4rlN1NZmIHRW0jSejYCh9AJEjO6Wc44t
	 X+FfW3TK+T4R3Zvrf0wiOXt3CHrAMgmcMKU0dJ78gwopn5h0opL+zjtvTUccS2K7lPR+h
	 0kUWAQig7fJuxJT4Ep4vkAqLKHEnAqQf9nuphhU8alfrVSPeMF0xjtntsTuxdC2d6U2ts
	 xYo9f4m+f/dxh2veZxgyZSlatQo3ux9jqJ7zKWtPPcurQhB2p+L4skSQFh9v8qqPRYNi5
	 szdhXeCBcF1NZIroe7zK8O7Z7uc+b8CplWmMK6xo6/9/pQpN5buyefCFU0GQA088Y4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698216;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=/VYGQlK8sTniCxNN/o2N/jIA4jSrle0yoE1ei/98tdI=;
	b=jnJUt5wpVMLASnSoFSxZMXZdYAl+zIBh/l3jKUHoppBsrMTwU5B/mhEDIcYrlGyfqUwt
	 +xWLbEdqTGh5UO8PXIz5V8ia53qGsjMkU7Jd1g2aSL29CFIl7kFdPBc/uzulD0n858yxP
	 pTZiexcMCkUs/9ZZD8z5vy4/s0l3tJw15NYmbUumwR7GxeduHbt4MuIPirrXpTnwGv2LD
	 bB4J+I033I8HfhDk/8xvZIWdWG20Lk7dgNlFzbDJWEhfR+ymh3Rat53Y+H4dFAJZDbAJa
	 +qZinAin6GEc04le0yIHNLSJJFfZbOKY7XV0DvWE7qIou5GpPx0h0KUKqG2dNg8dsoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijAZe7oN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D0B606A697;
	Tue,  8 Dec 2026 02:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijAZe7oN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEF611F00A06;
	Tue,  8 Dec 2026 02:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698215;
	bh=/VYGQlK8sTniCxNN/o2N/jIA4jSrle0yoE1ei/98tdI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ijAZe7oNhhA6RbwpWWoLAAGBTCPj1gsJtnyTF/D1isblaraZKG50DFO3Lm5CjxiG4
	 p65362TITkzQHZRIix6zD1tmdQyDiZasBjO3xScbe0cF4P9ZHFbSXbhFx3r2v2bYsE
	 k+zHDdFeuwtq69POGTsls1iOLnv5Zym7e/VU3wUjeSUwm9t7AGLCgX466h9FxTvC0C
	 OqFwZbiTFwmzpkOXjVPAbXvFqMNfr0nXMvfcvCM9MlCQdZR8J5Uku2vJrI4csmz3JO
	 UqKvuHopNAdYGS3fKf5a5bvRnoaSquIpsQatiFvHYpPWM6L62BJyXY5SVgWq+fO93q
	 9XjpvkC/sF8RA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3D073924A6A;
	Tue,  8 Dec 2026 02:50:15 +0000 (UTC)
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
Subject: Re: [PATCH net v5] sctp: fail the association when the INIT-ACK
 cannot be
 processed
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669821440.427128.14444523473504721281.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 02:50:14 +0000
References: <179606760834.392646.8338794156534192538@gmail.com>
In-Reply-To: <179606760834.392646.8338794156534192538@gmail.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, junvyyang@tencent.com, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 04:45:52 +0900 you wrote:
> sctp_sf_do_5_1C_ack() queues SCTP_CMD_PEER_INIT and SCTP_CMD_ASSOC_SHKEY.
> If either fails, sctp_cmd_interpreter() stops there, but the association
> stays: with the peer marked AUTH capable and asoc->shkey still NULL, a
> chunk that the peer wants authenticated, such as the ABORT built by
> close() with SO_LINGER {1, 0}, takes a reference on the NULL key:
> 
>   BUG: KASAN: null-ptr-deref in sctp_auth_shkey_hold (net/sctp/auth.c:113)
>   Write of size 4 at addr 0000000000000018
>   Call Trace:
>    sctp_auth_shkey_hold (net/sctp/auth.c:113)
>    sctp_control_set_owner_w (net/sctp/sm_make_chunk.c:112)
>    sctp_make_abort_user (net/sctp/sm_make_chunk.c:1016)
>    sctp_close (net/sctp/socket.c:1564)
> 
> [...]

Here is the summary with links:
  - [net,v5] sctp: fail the association when the INIT-ACK cannot be processed
    https://git.kernel.org/netdev/net-next/c/3604c92ee408

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


