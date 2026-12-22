Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981619;
	b=XW11zIroy435kIZnFPusw3rI4weOQ70ZgOzWVkjiwWnwUnbsyElyePvtZcEUoR0+wUiT
	 30o5dDFM3edY+ZjPGHCiiU5G3UaZWkITswNwpBIRZvXHbN4LZoaS6mFxDsDk+EtZIM73G
	 vu5uhieapSYPWF90sH+xytLEa7m09kCgsxct+6xZ4OeU5rPtb4ZEaLl0KeejCKDtLzZxx
	 KP6Ziw7fLErGS0WwQzx75XVgEPASxDIbEjBFXYV36OHvjTelhB/i/+RVBTddR5sRyT7sy
	 sVko/HnqtUWjBHlbwykzbr20RLOcynWJrLFzngcGP8NfpZPbp5EcwBt/Vwr+Z6UJH/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981619;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=LFakktOT8UWzldLBpQ60sK5mKop99Zuey91uVQ4XKpo=;
	b=1PoTzBBed7KXpk23/MwWWB5bG7lCRmQWCR1pxOu80LkNNAm97fn9yJlInqJeWgjNjK4Q
	 Ld85ZC0ENEgq8LIKbDAB6iEyhh+YDROzHIQ+JByD3ZeZ05i2SAXKazatmEUlqoxy9lPgL
	 m9jT9P707JRNOfI+jTxMCs3aaeUgAEy6Xkj+xPKxSce0xe0MI8J4Ch3uIV7O+3xfvNSjI
	 ibubI2HfJYqW2ot6gLUC/rLEwvasQMD+ZbF+9CvHMk0RE1pdBfgt8nunGwPAjxJ+7wZDu
	 svsIvwWYevDnZWkzACg3tp+KamJ9RFCpbfEMmzwtFRrlnZO5mngRdC0hoFuJ+SBpv/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzCWqFBt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C32606A338;
	Tue, 22 Dec 2026 23:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzCWqFBt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 015681F000D9;
	Tue, 22 Dec 2026 23:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797981619;
	bh=LFakktOT8UWzldLBpQ60sK5mKop99Zuey91uVQ4XKpo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bzCWqFBtDqAHgB4X4QHMWT99xpFcv2ol2d4hGmeaYX2IgIJkaXyUJDjLd9jS+Vsml
	 Esx8ATa9mEZzh+zk1vETDb4Ho4Zt6iQWKuv0jSWcjvabJbPJiiduuhp4ZzPpfHdsXi
	 svTRn4IjYzoJHLWXOT3avjbEXaUNOyga69VHl38KGUFD8l8E5dS49XFX1pSmbcQ8ND
	 ctjCmxGOuu0ssmJgZvhOnRs1GBkLuLtLlLXX2VrBCc3eq29MstlvCfyCzVgHV/hEab
	 khQX1R901/7rbUv/So61tCwGVCDVcU9t5o/JAjeKNbs2+jvZkZYVO9PpjNQJbWDv9V
	 gniv4MjPzUnKw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C493808236;
	Tue, 22 Dec 2026 23:20:18 +0000 (UTC)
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
Subject: Re: [PATCH net] sctp: ignore a late T1-cookie timer in COOKIE_WAIT
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798161749.1339459.17703605943677626351.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:20:17 +0000
References: <20261217011328.103012-1-z2ad0nam@gmail.com>
In-Reply-To: <20261217011328.103012-1-z2ad0nam@gmail.com>
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, linux-sctp@vger.kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 10:13:28 +0900 you wrote:
> A Stale Cookie ERROR received in COOKIE_ECHOED makes
> sctp_sf_do_5_2_6_stale() stop the T1-cookie timer and move the
> association back to COOKIE_WAIT. The timer is stopped with
> timer_delete(), which does not wait for a callback that is already
> running. If the timer has expired on another CPU and
> sctp_generate_timeout_event() is waiting for the socket lock held by
> the receive path, it gets the lock after the state change and runs the
> state machine with SCTP_EVENT_TIMEOUT_T1_COOKIE in COOKIE_WAIT. The
> state table has sctp_sf_bug() for that pair, so sctp_do_sm() calls
> BUG() in timer softirq context:
> 
> [...]

Here is the summary with links:
  - [net] sctp: ignore a late T1-cookie timer in COOKIE_WAIT
    https://git.kernel.org/netdev/net/c/ce4ab1f4b118

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


