Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793625;
	b=Eo9icJ7CfqX3Dhp3wglko3X4WTD7aCW0aZaEeN+NSDeTOXkTg6dq7QtChj5xdTQVWn6Q
	 LRoDN0goh6PAUHpoM+hL7GuGCQiw+gcmBDho9rRC2Y5jRtIyZPjrAoJuugFjID41RLYxo
	 p7MT0tzkGFmfbpLPboGCyiawpFKetJIUJPGH4azFXd+DTfVHiTuUjZtvFHH+6lJ4bMyhu
	 w+TuueET5UwQhDw5yF5gO19g9Cy8B7i/mb8avTdck6sM6DbyjE5gdTLSML2wH0ao3zfuR
	 OGM/guj1CLkI9Hj0tzfEUEmE3Ag+wZxUi8KlsR4DNSwN6DNhG+qkz8kJtlg9ejoz7OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793625;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HgvGR6Ea5qDlJksbwAPblkLbRkvRJgCRCblwrmsfZhs=;
	b=Lpk3DNUUjZqwckJHelpG4fUOBs46zpBW3ZdLmEUq1m0UYilH/k+oxdCE+lrQtICdcizH
	 nAYSlGx4gOWbu9PxsB/Y5pgjnjJ50rrMIivnIR6tgyrro4dSFDGHm2TBAhhS0M9taP5wB
	 Y1oNO4fVPOcabx3xOTRnQXvSATPr1erL1xC5JmrLRBzDUiJNKoroUPtwWVLKSNJIdmLAr
	 zLxIGztu4Vcwa9wcVt0iyjnGbzOOGGQyFBHMxF9ntKJb47XNRTOHPsbNQg6fLiFaTxb6W
	 yWWEZEfBltVQ4wHneRKZ8mqc2bYlJWKQSdugtB4gkOyZC5yKpXwfM51jXVA3sfgrokA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fQ1/ZHOP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932A8606A338;
	Wed,  9 Dec 2026 05:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQ1/ZHOP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6244A1F00A04;
	Wed,  9 Dec 2026 05:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793625;
	bh=HgvGR6Ea5qDlJksbwAPblkLbRkvRJgCRCblwrmsfZhs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fQ1/ZHOPxn+l25/z4SjStVDmtecvRMAXiqAHjNRIpvzXNfG/6jWIhnFYuQbSsiv2R
	 0PnYfsl9VhB1Ko2N6atb7FaIly6IPr3GBHHheCZ/VJvVKtczRlPKW7ekGc1gKVp6i/
	 f3CygTRVIj9NTxPfR6P6IeMr1gVOobRz3KQcY6Tdd/DdwCndP6bdvp8EUUTzP8ycho
	 x9LQkxyrJmGOEs/WDGZ7aUNfK7YGxxcs/5Fyj3keC7aeOWC8yQp8JjYdIjP1IMFLWe
	 Nw1RZT8WZDD/HC/4Jo2IqjK79mHFVy3ZCfgdDTFU/zSJvaFvnk32IApzTyJSBr05Lu
	 c1VD/VvkOnZ7A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C3B3808236;
	Wed,  9 Dec 2026 05:20:25 +0000 (UTC)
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
Subject: Re: [PATCH net] sctp: validate the Unrecognized Chunk cause length
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679362390.1636849.16864824322190463554.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:23 +0000
References: <20261202165010.50048-1-bugs@stellman-greene.com>
In-Reply-To: <20261202165010.50048-1-bugs@stellman-greene.com>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, linux-sctp@vger.kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  2 Dec 2026 11:50:10 -0500 you wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> sctp_cmd_process_operr() reads the chunk type inside an Unrecognized
> Chunk cause without checking the cause length. A 4-byte cause passes
> sctp_walk_errors(), so the type byte is read from past the cause. In
> the case run, it comes from an ASCONF chunk bundled after the 8-byte
> ERROR chunk, and asconf_capable is cleared.
> 
> [...]

Here is the summary with links:
  - [net] sctp: validate the Unrecognized Chunk cause length
    https://git.kernel.org/netdev/net-next/c/e3f6140fe693

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


