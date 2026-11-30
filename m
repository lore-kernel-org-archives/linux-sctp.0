Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010620;
	b=sMDwZXj5KOt3hI74Ynskk7gHHd4UQMF3WDHRxCtubGCa4LxcXPj9RVspDIYf+CZcaaF2
	 Dl+5TP5yqX5Sg5yA16g+lAoVzmwIrwMrYJ5yFfgz5ROyWKEnn1tMqspz3yUKcwQVczjHy
	 V8cRDEyy/G6DnFoVvdz4KG6YfUQkUn8n1IvsHItTHNq3DyxpsEIks4KLMZ1fN/1yCcud1
	 jl5PXxOpbDCgL8132TYXriTJo4gU+9AY2WV5dGuOW/9NHxAjb51arhFtYjK3TDSUF62Rw
	 1SR0iR35TS9QlgamvrHcpUTTaGMpyUFU1kGlPra0GYyAasI1LqtI7VA8tlzJgTXm2Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010620;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=jf+5OOzRKvTWJiLE9AKo21rGVJ42H2ND9f4Xd9IR8tI=;
	b=Q3bcbQObZ6/BZUt8+valtX7hXoPOkti5pjus5WNDbQJlOAPe9kO6v64cfQE2a3j+kVRo
	 CU0acdwHDRxlQs9O6+FReJFIwz/vCC+IvN2PsHwIzA691jXEYkbG87Da75OlrI1io7pHX
	 Ki7kJfkhQ+vig6ep/qDF3Cf4GNFR/6xvxVbK9ZsRwzIbBWMgwztzzb6bRrp+fevYBng2C
	 +IIYiDRRyv0ebZDk35qywaffDt4aWBAN64oGGpn6M7b4a1FzPJmHcFqI5DTRaSL4ktqQa
	 o4kDJuB16nS9XdbpKpiWfB6ScoxO92NVzF3QrQUAfDvjf0nG25rk5m6iAOy8SpQyL2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3T1U5wX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9E4606A68C;
	Mon, 30 Nov 2026 03:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3T1U5wX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5DD1F0092A;
	Mon, 30 Nov 2026 03:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010619;
	bh=jf+5OOzRKvTWJiLE9AKo21rGVJ42H2ND9f4Xd9IR8tI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=X3T1U5wXEBIFW/QD3/3JmpLSZf9V8fl3C1kesHNPdvmu6B9ETfUX5F0P3CWUne4Lt
	 WDmChP7VfIQS5HtMYiEAg7PzUq3jLULY3E/Q1QlTe3M9OvmKMZz2g86yYCJrmYnhgy
	 /hnE9du8gqTUwHYU5OeJAsE4jHzhlalyYtbdLWG15ooKnCv+MiM3shfeNf3WD93JlV
	 XSs9jyM2+qAAvs1T1XLO8jrGefI/94LWbu5n7F3tJIrVvdWNehX4+Pnx6mdOm4OEkD
	 Dc0BRLCtDJ+D/oMUd2VvAWDPCJe/fMeXXmt00G387LvheGdJjt+2Da8qudYW+Smb3O
	 d2mviAUvYeE3g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE8A0392EA7F;
	Mon, 30 Nov 2026 03:50:19 +0000 (UTC)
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
Subject: Re: [PATCH net v2] sctp: preserve the peer transport during INIT
 error
 cleanup
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601061824.3033121.8835949784967442113.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:18 +0000
References: <20261124022107.32283-1-ljp1205831794@gmail.com>
In-Reply-To: <20261124022107.32283-1-ljp1205831794@gmail.com>
To: Lin Jiapeng <ljp1205831794@gmail.com>
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 vladislav.yasevich@hp.com, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, jiapenglin@tencent.com,
 stable@vger.kernel.org, corvus@tencent.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 10:21:00 +0800 you wrote:
> From: Lin Jiapeng <jiapenglin@tencent.com>
> 
> sctp_process_init() removes non-ACTIVE peer transports when INIT processing
> fails. The transport matching peer_addr may itself be UNCONFIRMED, because
> sctp_assoc_add_peer() only promotes an existing UNKNOWN transport to
> ACTIVE.
> 
> [...]

Here is the summary with links:
  - [net,v2] sctp: preserve the peer transport during INIT error cleanup
    https://git.kernel.org/netdev/net/c/df41f9ba1ab1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


