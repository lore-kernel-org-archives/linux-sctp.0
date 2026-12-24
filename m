Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798070406;
	b=XjdXLdP1sw8KOfVqGYszpctzfBg4DkWTliZTybwBgwiTY4OUgtbrKv2C3XTd2jJ0knpS
	 snyJzEOTIXc4IsiaUAeNV4T/n8OV3pwA9CA7MAO+cAw0FRZ8ONRkfZqxyDAhnKP9ce/i/
	 xvE/IqC5nbQmsxQs/+2FPa2CMoLEsEEOZKXLNkS01swmJa/5gdM0KrcDKRvMu1l5a3yYO
	 1WejtlyEWY9GrdRiaw2Qsx49R2rFJycGZLNlUAoCquoa5k/u5ElaR+Tru8CYYO8OpM80Q
	 fl+fCB+brz1/X20N8RD8HU7xQ3hhrLB3yksj6xy3kzyHnM0dv2cxYyM2F9jgc7vAO6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=nC9qr8jT2ixc9drXdYyr8y0anFcn6VJJWRpnUBoa924=;
	b=CGA0k4fBPCWJVPUUKNS5+PH+5U70sySmwBB6850x4N9JriWTNDWSN9KU/FrKYKNI5eCQ
	 UgIfINwYzzfp5H/dWRdyIqLghbCfAw+xPmG56o3CHJzcME1ABxiciOwr3KkP+Q5YNpdPX
	 3h2knpPJSRqDGdV9KaaQWRt/tCbVcgGf2qFnmb6VlwdnZ/L+a24i6XB5JtDiZjMEtWhtn
	 6mPLbOqYpb6Wga+0kDIxgn4a6jS7/4u72DeUQZFetTVFIngpao/bF7Aj7yQeqklHeG7hy
	 bVpM4nDQSK2pivDFbLeESYDV5UyT0eSZKS+Tk8dQ12aA75ma8Xj3mJrS4LY2m6QjDmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MT4WxtyY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89404606A31A;
	Thu, 24 Dec 2026 00:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MT4WxtyY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4939D1F000DA;
	Thu, 24 Dec 2026 00:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798070406;
	bh=nC9qr8jT2ixc9drXdYyr8y0anFcn6VJJWRpnUBoa924=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MT4WxtyYIgYWgKcYYqYnv9GwUPLjzQOQtrZMz+W3xXDATA+CT9cfqLtudMSoq/Moo
	 4pG7XcwIlmc0rysavyjavcd3Fh+aU5bfkPYMu+eqZg1ST08r51Ak9aJU+b84MJNRc2
	 fAAR+jS1u+1LUqNarcX4D/Bi+6KJbUhUjBcM3qUHMm2VS3md0NkgyGgC4BOW9Y9HaC
	 QqwxosM+ERlkC/1aRvXtQJlQyU8dIo9CjPlPwo0CPnjKOwtG9VPGOWyK9XdCuQiCvh
	 7bTI/LUHwtqyX6qzfbf2Pmu/HVwbx+9Acfrfx0UuxES1CP49EPcE48+j7+gIaAniUD
	 KA6rj2tBhiSZw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32AB23808236;
	Thu, 24 Dec 2026 00:00:06 +0000 (UTC)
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
Subject: Re: [PATCH] sctp: include the last complete chunk header in OOTB scan
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179807040500.2054038.3333620801836034109.git-patchwork-notify@kernel.org>
Date: Thu, 24 Dec 2026 00:00:05 +0000
References: <20261219044738.3926117-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219044738.3926117-1-l1za0.sec@gmail.com>
To: Li Zao <l1za0.sec@gmail.com>
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, l1zao@zju.edu.cn, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 12:47:38 +0800 you wrote:
> From: Haocheng Yu <l1za0.sec@gmail.com>
> 
> The out-of-the-blue chunk scan stops when exactly one chunk header
> remains. A final four-byte COOKIE ACK or SHUTDOWN ACK is consequently
> missed and the packet may receive the wrong response.
> 
> Continue when a complete header remains, while still excluding a
> truncated header.
> 
> [...]

Here is the summary with links:
  - sctp: include the last complete chunk header in OOTB scan
    https://git.kernel.org/netdev/net/c/80f351925fbe

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


