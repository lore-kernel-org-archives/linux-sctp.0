Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981613;
	b=j4nkm8pQ51JCAJmZwH1k5FWqsx1ag8XEvorhsb+T67pvt4xDIWzmrKhQ61coy4AgbY2q
	 QE7jeat1Qzionc9b+Yzqzw0cEdiJFUyOvuylIS6SCB/2c6GMiQl43l/hCPAp65QH0Rvxb
	 5JCsiQxE9jxfIwWXaJ7IxR9Rlw9/tGYbIfRLMPfSJCmaJJCei5tu0szWt8CYd1aMpJGaK
	 s0rcuxFUNnmYeEcqABEZznzMQWfJuWQ1KOFIKfqDpV2zhfdXi5MBlYfJRd2iONVC5w6By
	 QbUhEZ85jYahvH9rNDb+Tii8rtjCgFO32adAYoKr8Tw8yRmCNDt7eCZc/mXOTP083pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981613;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=i1ilw8ysbh1CYV18PjseX8b3tiidPR/8HIO7CSO9ffc=;
	b=PWhOWWgQMvFzPojXrZWSynM0C1eEwHozJ60gGKSKLevzeHLRgCvMHv/NJ8I+/sVDWyWy
	 ttm7XNr+pdU6dQOOtjFJVkb0McMAU6nZN+XyCXnq7fulPdyGlob9+E46nizz0tlnNpozd
	 5jxz5fiOpW6IIn7PX1CGs+SWE6tSgF0Urer7DUZYK0v14vEteCUqKcgISf8e7OQYCe9hr
	 i9LKxhNu4NzSUvyxSN/45UXRrc0d3BU2eRhefXJk76QgiL+BbGElU0TIa9ODPkTKAFg8R
	 biD0w1V1YLZzq3UkutymJ38wW2TWhvU6Fd/C6vCRIxfl21g3OWtGkYcW/X/cvMpnAXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrjveW29;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A9B606A338;
	Tue, 22 Dec 2026 23:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrjveW29
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0080F1F000DA;
	Tue, 22 Dec 2026 23:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797981613;
	bh=i1ilw8ysbh1CYV18PjseX8b3tiidPR/8HIO7CSO9ffc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DrjveW29I6kUFjSokdMUQBXX/8kqWc1SpN9kXV3kBMnC1kECF6Fmy/HAlnqRp++Uc
	 GgbJSeCmcH3cbGwKzxZgU55lCwG8eVqdLbLy1h6J9XPiep3CRm17qwLt9QgCiTtVdl
	 xcKjC4dG2xDABDjHbAhpFaQbhl4QlDAjcVXwUA7l+QdXsyt6vlrf7JwL35m2y3MiSd
	 X6M8D5j92gTnY0UmZ+Gjdz7A8jtBKD/xk7NKwK90+j7VQ58or7lpP6m/dK4n1ltlV/
	 PnUnMEHH9+oyhJCxLxwlnGTTndpZfTQknOaNymqN70LyuX972UDIPp5Yo2JHbNDthj
	 LpRvRQ1FEYQQw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E203808236;
	Tue, 22 Dec 2026 23:20:12 +0000 (UTC)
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
Subject: Re: [PATCH net v3] sctp: preserve linked associations on send errors
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798161149.1339459.15194334266326028761.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:20:11 +0000
References: <20261216182843.515742-1-ryosuke@ikotaslabs.com>
In-Reply-To: <20261216182843.515742-1-ryosuke@ikotaslabs.com>
To: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 03:28:43 +0900 you wrote:
> An addressed send can create an implicit association and then drop
> the socket lock in sctp_wait_for_sndbuf(). Another sender can find
> the association through the transport hash and establish it. If the
> creating send times out, sctp_sendmsg() frees the association and
> the other sender loses its connection. Holding a reference keeps
> the object allocated but does not prevent this teardown.
> 
> [...]

Here is the summary with links:
  - [net,v3] sctp: preserve linked associations on send errors
    https://git.kernel.org/netdev/net/c/d91232657fbf

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


