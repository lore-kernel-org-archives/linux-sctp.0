Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659007;
	b=IReX54O+yKzURoAXcFvvXP8wuOggP/shHonBxzj7pXTYlq1JaDvJJV0HeGD2KWxmlC+V
	 90BM5THQGmrK41QNA9nDMoA0Iqjpxg58luO4xBPtjvLDdRWygneFLGkk8i9X1zZziC/8J
	 WmDYtUvIQbbmWIqHBgaAPTWryePwyl5WaU+aGa30Njq1FO6gDt6a++m6W8LoQhSMOzkpC
	 Of/j6cRXamQuGJsglQEfI5p8+ee5IINfJmOmhXgso/Xc+R46fHdfuqxt7bjD9Y//qS4j4
	 PwQCAWXYVIZFJvswPElOF/rYHo0dwJO9JKrteU0YiO1Z4sdROV96+5ElcI5mv2Aoneg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=1PDSXQ9X6G7484VOhRri2UsLhcH62M03BcoYNai+gQ4=;
	b=J3tH5Ol9uiSY/4ou4uLZMWSAHFW45KRHqADUXL7qSdOXEPlpieatCAfxh/vvBx7zHOi2
	 sLWbEUCZKXjfWZ/i93nA5M0V4Mg1th8+W60WOYgcZeseaoQwdK3Hqb7x2c7dla0RBZpW0
	 GhdQ9sGHcoD5++wjiRpsXjZ+8EGWa5S0FcdJbhN8W39U1Tfx0u4S0ADveMsxY4FEIfRPQ
	 Cmm5yPcJ0Jc2GCEFaWGT9K62RBhg9gyMMlsgaSrCxgaH++qiV2YMlwxupXPFZ5/5fPeOu
	 tW3Ibk6uHQ9tNAvQO51d6Ohp1O1O6qMRNnjDlGTR3Jw8XvcEdNxHdW19CXZ47IWopFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7J+WCfh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A601E606A31F;
	Wed, 30 Dec 2026 19:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7J+WCfh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42E4A1F000DA;
	Wed, 30 Dec 2026 19:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659007;
	bh=1PDSXQ9X6G7484VOhRri2UsLhcH62M03BcoYNai+gQ4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=L7J+WCfh9Q4Lkuf8FEnT6oix5K1YkM8t0wgCnj5iWK5kA7FZPUprUiWB4Klp9UbxR
	 9TXQanudEOCj0wx44Im8orYVatjJ2tk3oxlpnJ4wxDwLwr4CzoGSBOWHBqJJeZL/53
	 JnXioP8iYBXtPOG+NMuAZK1lmw2rEpeSLCahH2yeqATs70DagTn8QRPPiXBUoZZMbq
	 1qFw+1Vx2UFjveSNcbwj7+Q4aLKgs8GoSzGSBtDR1epOYWqoR4cgGCJjLoZpEvaSLA
	 c+OEUDXQd0sBeYOgXxB2Opqrx7YS/F1onqFKeN6OeJQSqVMve9wOTZWdUf8TWqPEdT
	 Q/40N0IIlEY1A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CD64380820F;
	Wed, 30 Dec 2026 19:30:07 +0000 (UTC)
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
Subject: Re: [PATCH net] sctp: wake all asoc waiters when the association is
 freed
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865900604.3646847.17025812148708379172.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:30:06 +0000
References: <20261223012403.3843534-1-zhenwenliang@google.com>
In-Reply-To: <20261223012403.3843534-1-zhenwenliang@google.com>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: linux-sctp@vger.kernel.org, netdev@vger.kernel.org,
 marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 01:24:03 +0000 you wrote:
> Senders blocked in sctp_wait_for_sndbuf() sleep exclusively on
> asoc->wait. When the peer aborts, sctp_cmd_new_state() wakes only one of
> them, and sctp_association_free() then removes the asoc from ep->asocs,
> so the write space wakeups from sctp_wfree() no longer reach it. The
> other senders sleep until a signal arrives.
> 
> Wake all waiters in sctp_association_free(), once base.dead is set.
> 
> [...]

Here is the summary with links:
  - [net] sctp: wake all asoc waiters when the association is freed
    https://git.kernel.org/netdev/net/c/622dbaea866a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


