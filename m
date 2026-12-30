Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659018;
	b=grkdbaMaTLwWzNsWYBHBMX/K1fQsOQTPhj2xjKfLc+R70S4SfGuixgdbmvTx7md7DgZT
	 29AGhN3Eg6SekTDiCjvXxGF1EUlA3UrXgoYlcqv5ETlc1oT6TzG9jsdDHuJFsax5ssjcz
	 DBNs4PNQxvP0pXII1AbRuyipvebZgEG7b6LDK+jehymuaMgVbcsWoBRs75xn4ECOBLEIj
	 uuY/aUD4lOapNu1obV9V1EMnWCXuIm+MYlv11guf4wOXIwmPD75p06auvpW5BiY5Mb9ME
	 TDAmjrAGNhT98DrwluCAMmRRjVRUSrnRyb+SlqNbl/dnXkEcWuM6YvM2MmZrfUdLvyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659018;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Bt0OpDUhdfdl/xkIhttT8R55/Ut70/BcYpy/DhkD7o0=;
	b=Cr2vu5IBdTOyqI9gznOsunnfQrpMQmLgTpODtqgg+TF7IFLBc5xR1et1OurnkojTp5u/
	 M1CBSZ6q4AiVJPkuucguGtUg9ZfEK5WPPLAZ7yF+r5E9ismYjCy7IA8slIIeCvgz8uZ7W
	 /SfCziNodfE/u0I9zcNhZ3AmKptZcJTh9DvXRLhPDEX/y/+KYGBmjlQWKDRPBogWsSdy2
	 O6z4wBi2ordzFn2R8iWMGbJziJl/tj+6luiV8XU1JTqw4b/WOGDEOi+X3GadqRT2cMqVM
	 HhXl04LW9QsKgjjSpWZAPkGhYPg7oLfcFaPgYVI6JCVXEgFTbm5BqU+veI+d3Cqd+Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVbIOTgt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AC6606A31F;
	Wed, 30 Dec 2026 19:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVbIOTgt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD1391F000DA;
	Wed, 30 Dec 2026 19:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659017;
	bh=Bt0OpDUhdfdl/xkIhttT8R55/Ut70/BcYpy/DhkD7o0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LVbIOTgtUUUp/ZnhHDXHfYTCq64K6ZshSw4yPkxT/5KlIvRhOompfzjAz36qHoi3F
	 xadE5Ypd0b10DOtmqxqwHeAb2WJT6v3G4UvX9W+e+LssuMHBM5j/dm/Sfv6EKT2197
	 KoYn7fufQkY3gsaODsqpEsEbWqdaRyAU4TAqKUnorU2AcyQki7rSwwlxShl4itLnTA
	 1TCZ1M8Zl78S580EYYT1IR2ZMFPkaPY0E9GGndpHsyGrVg8Hvx5KUvm0xPWADaDpVJ
	 H0nDhNxO+rSMF9bVq2ApuTg39qURB6/xibeGoOUr7a34Lci7bSd9QAzpOZS6qm8OtX
	 xIoWrcGYPwhrg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6B3A380820F;
	Wed, 30 Dec 2026 19:30:17 +0000 (UTC)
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
Subject: Re: [PATCH net] sctp: set peer.auth_capable only with a valid key in
 sctp_assoc_update()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865901628.3646847.13529931216585144056.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:30:16 +0000
References: <20261221180749.3849350-1-zhenwenliang@google.com>
In-Reply-To: <20261221180749.3849350-1-zhenwenliang@google.com>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: linux-sctp@vger.kernel.org, netdev@vger.kernel.org,
 marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, wbriggs@cellusys.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 18:07:49 +0000 you wrote:
> sctp_assoc_update() copies peer.auth_capable from the restarting peer
> before anything that can fail, but sets up the association key last.
> If sctp_auth_asoc_init_active_key() then fails, the association claims
> AUTH without an shkey, and the ABORT that sctp_sf_do_assoc_update()
> sends for the failure calls sctp_auth_shkey_hold(NULL) in softirq.
> 
> Set auth_capable only together with the key and clear it on failure.
> 
> [...]

Here is the summary with links:
  - [net] sctp: set peer.auth_capable only with a valid key in sctp_assoc_update()
    https://git.kernel.org/netdev/net/c/a42e9d355161

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


