Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272807;
	b=uagKDT0Th3ZJJcIArO+EkeQU7Re8Vi5nJTnqTwtdZa02FyFB93nmXQ/XjTtMxvCiZa7t
	 TZcC2uF5ZkbGgeIBLYvp5ea91RUq8cPb9svEjar5Ys6dlFhg3xhZi/Z97e/g5hpwMciaP
	 U4okP6vhuUzKr44WeQY+FvXrWRuXjx2puF6KB2lRtb6mwEcSB7r6aQEk41wl68Qapbk/1
	 CNh6Q7g1tw6CgDTteHD+PzmSqyY5vSjOrfqBdflt5G8RVuSReK2yxQ9iK6urS8YkVUgd4
	 YRN1FBb4sG8e4xji7lrH0SAKO+iIS07+17llGg/XnDiwbhMCvdTuwaa395m2zB7JVSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=SASLPNntalA0TOzO8bxQjGeoSvlKjhSKVruLY1PeKvo=;
	b=b8tNZHErHGhHSQb2FvRADm6zTmcKTIoPz989wsm9igxjv8XdEXjKRbrz1nWufQG1F8F6
	 qotqk9Kg3Vz99gITDq9brEDIwn4pQKhWH47f8ZL7u5iLjyGXFWrzt6P/yZbBKIjYKdn1u
	 esXD/obMnCmuThVKCMZarj8xF/ODK082BxPCx197sWrwjgYV4i6IOCmD++PzUbIJqqo73
	 hZ98h87QByEB8O4UOn2n1yaTAnCf+1bUP4S6zeE1UfgYhSLQH1Pvma32bODjPm0/hbky+
	 McF9kqkCiBF0tL7BLWwb1mi9Ks/r3RZsWR2IdMOB/KFibIyPl8nRfRhEtxOuUABytnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfdLAdNq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA10A606A322;
	Thu,  3 Dec 2026 04:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfdLAdNq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B96501F00896;
	Thu,  3 Dec 2026 04:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796272807;
	bh=SASLPNntalA0TOzO8bxQjGeoSvlKjhSKVruLY1PeKvo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bfdLAdNq9LlfVpbDlE8MqkpbH4rHqBpyoY8+dupBFo4M0R30Ba9zqeTFkitYpW01H
	 6ZJeIgIIVTIRbOOHyhkj8u/2iyiK+v3b0MBHgaqZuPKhHAVUZd5WLMvbYtFfcBV3GU
	 SPTiOG//kjayHg9plZ2ouXseFk8GQTCjXyi7CzWEaMIb2fFOtQG1iaDashUYgxnIIO
	 A5pg8ZrnwyVNumVxgEJvwUYHd8oZw5BxjCq6IggNtBtb1NZwSJtqAxM3b54QSB1kCR
	 9ruS8iWhf3DblxvV7PlIXJtroCqiOD3YzmKjC4xrhN914LpfMl6ii5hJsts+cXnxXd
	 lheSjy3BkcGCQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE8743808236;
	Thu,  3 Dec 2026 04:40:07 +0000 (UTC)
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
Subject: Re: [PATCH net v2] sctp: copy endpoint settings to accepted and
 peeled-off sockets
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179627280650.2359732.14115329176961357648.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 04:40:06 +0000
References: 
 <ad53ffafc3285da03f3b6a888981a9b30f8c3ff2.1795621528.git.lucien.xin@gmail.com>
In-Reply-To: 
 <ad53ffafc3285da03f3b6a888981a9b30f8c3ff2.1795621528.git.lucien.xin@gmail.com>
To: Xin Long <lucien.xin@gmail.com>
Cc: netdev@vger.kernel.org, linux-sctp@vger.kernel.org, davem@davemloft.net,
 kuba@kernel.org, edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org,
 marcelo.leitner@gmail.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 10:45:28 -0500 you wrote:
> As gomaja noticed, when accept() or SCTP_SOCKOPT_PEELOFF creates a new
> socket, sctp_endpoint_new() initialises the new endpoint from the network
> namespace sysctls and from the compiled-in AUTH defaults rather than from
> the listening socket's endpoint. If an association restart (RFC 9260
> section 5.2.2) arrives on the accepted or peeled-off socket, the restart
> INIT ACK is built from the new endpoint, so it negotiates capabilities
> based on the namespace sysctls instead of what the listening socket
> configured:
> 
> [...]

Here is the summary with links:
  - [net,v2] sctp: copy endpoint settings to accepted and peeled-off sockets
    https://git.kernel.org/netdev/net-next/c/e6c751e6baf1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


