Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973808;
	b=x9wqnn4zu8YTR1jX4n1PT9n6gPXJrjIAZmZYJNOdxMkuatTnHTGo37w0Y4MlE9MVQiwA
	 eLrK7qbO1/Ty33skB8P7G27zGzWKZNc6SjJuIrsw6tIwflfgNtSjYqHuTspYjKwdMR08B
	 g32dAl/Dcn6W4zUurNQMKZY9Ktf+2EZw13R6wdtO2tmAOo8imJYnzGdAMspBmSXdGtnjv
	 rYeJNMEN4xnvbW9z/aNQTUxPeYnbGk+Z5b+U+IJjcHzIBfYRyJv9ex9w5MlLRR6jidIft
	 jrq5vzEEt+ZFUzIJHMy7l8JF4kxkO+OvL5aF6M2GKX65y56wRedVqWZE0bOGHt9LEAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973808;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=79cIel4CggDtKFeQmY7hjW/ldQ4lpYf4f3j1b1uuGEQ=;
	b=Tdsi9Y0vub8zDuSiIViFN6xs58UEpwMsODAwH9qrZEmGb9ZnEFn6d3YEYO0s5AxtFl4u
	 uNs9uPJo3Rq1zFM/YO6cuICwjS0Ivv2VfwAff2/3fqC1HJYlcKdgAbbIu9q4/FbgvRMbD
	 csXnTe3j/n5yryaRrBB4J/RkuKotDGtG0TacmKCQP5y/0y6Zeyf+iuSgE9ydgzz41PL24
	 0Y2XlqPa0lHEeAy0T0Zbul7lHiAwOmeegYe47ggWlgDRGA+HI/i4P5bhPB4n5JHOTrZxd
	 RyCP74DbGuJNdrjsJA5MPiUF9732XvoE/ER0CfN5Fh2BAtR4mU+AuSefuJaOePv5shQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T1/lArip";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AD5606A337;
	Tue, 22 Dec 2026 21:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1/lArip
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DCFD1F000D9;
	Tue, 22 Dec 2026 21:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973808;
	bh=79cIel4CggDtKFeQmY7hjW/ldQ4lpYf4f3j1b1uuGEQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=T1/lAripcDDf/JYPeb5JCKNIZaFTMwe2dgKS+tL/tz5l8OmnSaD+L07zvqCtchq0U
	 yVq2oZ9MsQmsY6SXTxridA0iujqtvGGtNDId1ucPsvsHCH4t2GoyMPe69V6uBKNH1W
	 +m7NJJ7UnGZZBzPokjbCq826X520INwV7wQ2zk7uUV4NMtBhf7VT/8VfG9WEeKdRuP
	 /PyEMxKSlYnqD0+DvR+KHkaOQgRQutfwlKdi6tJAHaRs+T5SZKI4Ny0soubp2DjLEf
	 Od5sQlXA+X+tZfjcTz0u81YsNLE2GhqSMU3NlUBLmWdjAjK+eqdsJk4Rfb9QlohDQ0
	 P31+KBxt7abXQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32C0C3808236;
	Tue, 22 Dec 2026 21:10:08 +0000 (UTC)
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
Subject: Re: [PATCH net v4] sctp: Fix uninitialized new_value in custom sysctl
 handlers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797380674.1280426.16827678147483469850.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 21:10:06 +0000
References: <20261211171106.2775243-1-irogers@google.com>
In-Reply-To: <20261211171106.2775243-1-irogers@google.com>
To: Ian Rogers <irogers@google.com>
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, daniel@iogearbox.net, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
 elkin@google.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 11 Dec 2026 09:11:06 -0800 you wrote:
> proc_sctp_do_rto_min(), proc_sctp_do_rto_max(), proc_sctp_do_auth(),
> proc_sctp_do_udp_port(), and proc_sctp_do_probe_interval() point
> tbl.data at an uninitialized stack variable new_value before calling
> proc_dointvec() on writes.
> 
> proc_dointvec() can return 0 without writing to tbl.data, for example on
> a zero-length write (*lenp == 0) or a write at a non-zero file offset
> ignored by proc_first_pos_non_zero_ignore(). What happens next depends
> on stack auto-initialization:
> 
> [...]

Here is the summary with links:
  - [net,v4] sctp: Fix uninitialized new_value in custom sysctl handlers
    https://git.kernel.org/netdev/net/c/0e2485b4b5b7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


