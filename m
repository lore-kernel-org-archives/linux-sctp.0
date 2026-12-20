Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779409;
	b=efoxHTCP1Oqy3d3+iG4d1SjqKLctkmjrQ56jVihKAZgjEAvTRAWwca3pHgf/WB0Myg+q
	 vzRcIasHSxsMus+gZZaEKUwdi4Rh9SE31VDzHZZmsjlSUwfK+/n/pXQBk6tmgX/VCviZa
	 +2R8PWO2WBOmrvfyTxBExE25d49hgO0/z7VgEEtqX6EXmqqoeIWdx6JgbHyPVJo9ukyt2
	 E6PfRmG0blDm0OILyD2EgMSGS74dF2IRERbk0brX1viXqV3jMVndwfUlkh++gaParxlDu
	 DMm7gdOq0oOWY7I5yRkn0FyPWgU7t+Jm7nxX8XlnUq1vdrlU9SbRTePcEE4AYw52iRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vjrHOJekgIguebIN0qpwIXbBvBTqsu0gmMiehYEKFvA=;
	b=FiEmP/KkWWlzVgTNBELKNKrS5otnZKgTKelaq4q26lJ73IzMG4/L2KC2tk6WufrsLg/2
	 GufRmBtCpWvfQEK+T0jERPUv3BVF9wza6JAbibus0g0IBYMMYWIKerSYWkE6+mTMEYpZv
	 i+IH+c7FY8pDDtEZ9Ujo0UEdvjKLTYN4kyNJUVcKSmerVw9IP8dhTB7DiOcbDKyjBFKWb
	 5S7XIiUDZ0hMr7UzxZu8j66dep6T4UppKZSCm3Vjq9puhn6WRO//iLcxEvPbv/4BUebtj
	 kh6qv77AEJnNF76i4+4bJZkv4DHimhUWYfNpENseyv9YY054B0R/v1Y0GvcVhxUZXEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MscTfMM6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88FAB606A32F;
	Sun, 20 Dec 2026 15:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MscTfMM6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32F451F000DE;
	Sun, 20 Dec 2026 15:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779409;
	bh=vjrHOJekgIguebIN0qpwIXbBvBTqsu0gmMiehYEKFvA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MscTfMM6w0DVIdRXw9AQ0gdjek3uIYwYfGz0lSiF8xmeypGrrWH8E+gUVIcYTkjTn
	 /usFxGRbKmF8wa1rkGYf9PFb8A8ZNP77TVv6SkIN8n4oXLcrK3DoLY2L1SDb7ey/6Y
	 GfYJv9NU/KWnVXTXVjljOXP3pgFomdJaCZwhGK/pHNNRXDsGII62Au237c6GQxjQ7j
	 x0JpaL8M4KUHlbbJwKP1zYi24OecmNUlMsECryGy3LXtew2CNyWCtysIx2yC3aCHEG
	 CdywMuFaB0whLRIvEKopakQ+Z7Ce32asvvHc6t9/9apcX7jHbOSus8xdErz72DfVHx
	 kgSDQC6t5FtVg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 298A53809A18;
	Sun, 20 Dec 2026 15:10:09 +0000 (UTC)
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
Subject: Re: [PATCH net RESEND v4] sctp: fix use-after-free after association
 migration
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179777940781.2821431.15410908623879528485.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 15:10:07 +0000
References: <20261217030320.1656545-1-pkfxxxing@gmail.com>
In-Reply-To: <20261217030320.1656545-1-pkfxxxing@gmail.com>
To: Yong Liu <pkfxxxing@gmail.com>
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 11:03:17 +0800 you wrote:
> SCTP timers and ICMP error handling can cache asoc->base.sk before
> locking it. If accept or peeloff migrates the association in between,
> processing under the old socket lock can race with an abort on the new
> socket that frees the association's queues. Transport and association
> references do not keep those queues alive. With mdelay() instrumentation
> widening the race, KASAN reported a slab-use-after-free in
> sctp_chunk_abandoned() from the T3 retransmit path.
> 
> [...]

Here is the summary with links:
  - [net,RESEND,v4] sctp: fix use-after-free after association migration
    https://git.kernel.org/netdev/net/c/89bf6b8aabed

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


