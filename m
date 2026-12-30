Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598468;
	b=UafF1qcptUoRxjaM53S2O8Infs7U3wAOVMKRm6vo2kRpaGsrm9mPNi7jkEz2RVYerQdy
	 3/ydi0n5dhyQUfGLpZpnbk8hdCb7ww8WlvupqIiJIfLbB+JxsuCAaTiBLHlahO14BRF2Y
	 MyUvvrTUSlT0fYyqlgogT+U3YE9bXoRjdyV51jjYNjB3UYy2sySNhEYsbm6GUv/2IZxWT
	 p6UEKQg/ogTkxeV6E3xSULE24nARIqSSUPBaiN+HpO7kHwemnlWoltHsUrVALha8S3qRW
	 /GorMo6mQWyNSsVSOWUqpOeYr/xMkzkhchC/xaY/Sug5eHt/R28XZ3RNEc4MDG9yT2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598468;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=qSoXHMLVkLHJJvMMPQYIbQowCA9wxM0XoHyt/UkmqPY=;
	b=zcTF4cSPGB2tE2UFK6ojaJ3Ww1phLriPETemKTDLMRzYoCZJQPc+23NZaQA1T8AUrHMa
	 AAYdc1CQQyAH3xIqC43vhqBJXXISzcTeGUCn1H1ErynNRcm70hMhQl/ulvJQgZ+z+VI7S
	 irdGmq0Y/S5G1tq5eiNzz8LeJNm+kTDgRix9YQX/VSZMXHFu8RAi7KyDglC3Ec4STiP4X
	 3W2Zu6QwQfc0nkHvhBxER79ur0zMuLAexRfX5LuDcut/YgGQrihJVPcMAJ0ItFn58h1Yu
	 foqoSH8KftEwR5e5M58lAGqVD45e2U9JGYfp5okc74pkDQHIV6o0W+qksPMUteU4SFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4JWoBh2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8F6606A687;
	Wed, 30 Dec 2026 02:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4JWoBh2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE9EF1F000D9;
	Wed, 30 Dec 2026 02:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598467;
	bh=qSoXHMLVkLHJJvMMPQYIbQowCA9wxM0XoHyt/UkmqPY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=T4JWoBh2g1R5Pe5gvJ09QWnaZknjPloIvzs5IoZO5+8YRxKz0U5m7DhrbPp5g4KMq
	 I5FouKd5K/B+v5UUUqtMk/6CznDbWp5Be7PiabPy7iFsxIjbck2bNT/PbaBxG3Kp4E
	 41jKoz4ehuYkclYPQ5zOpHj1aDO8eLn2kF4MKqoJqr3fiQ9DQRL161a9h6VTnskUwb
	 MRLFXJSsTLdCaH9w/8MSDaiHRmRM0A7FEcF9OPvEjHLJaYgrYSwWNfCO1xEnkzHnOo
	 cRt7EU4DClyX9yocwDot+4CJI0E/OHgCgXVvjyGul7HcmYr2OgB3S/oY/9xKtPW8lz
	 ybqWQpR951QsA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C59380820F;
	Wed, 30 Dec 2026 02:41:07 +0000 (UTC)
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
Subject: Re: [PATCH net] sctp: pass af->sockaddr_len to sctp_add_bind_addr()
 for
 stack addresses
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859846628.3146947.11810738903082213157.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:06 +0000
References: <20261223142343.974201-1-pointerliu@126.com>
In-Reply-To: <20261223142343.974201-1-pointerliu@126.com>
To: Zizhen Liu <pointerliu@126.com>
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, omeux327@gmail.com, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 22:23:43 +0800 you wrote:
> When adding an IPv4 address to an SCTP bind address list, callers should
> pass af->sockaddr_len to sctp_add_bind_addr() so that the trailing bytes
> beyond struct sockaddr_in in the kzalloc-allocated sctp_sockaddr_entry
> remain zeroed.
> 
> Currently, union sctp_addr is 28 bytes (sizeof(struct sockaddr_in6)),
> whereas IPv4 address helpers only initialize the first 16 bytes
> (sizeof(struct sockaddr_in)). Three call sites populate a stack-backed
> union sctp_addr (directly or via sctp_init_addrs() in sctp_rcv()) and
> then pass sizeof(union sctp_addr) (28) to sctp_add_bind_addr():
> 
> [...]

Here is the summary with links:
  - [net] sctp: pass af->sockaddr_len to sctp_add_bind_addr() for stack addresses
    https://git.kernel.org/netdev/net/c/51e3c046dda7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


