Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360429;
	b=rn6H6z1HdxNjJFgZptMDkSytNzhUq0tGefCDzzsiiHHW40KZTusEKIaPY59mxjtLTcGZ
	 mg8njeLq52YooB2EFxgygj37AkrB/evRp8uV01bEM++WpwYWAR4Dp79c0hNeQ18NPhKDP
	 8Yq9mobT6LSkq5ccqvSdXzXWTaxcxOegONsCw+RTqMhpTm8TsNMJRxid2qU1U1ZocqEDB
	 F469sFwOYjSv8Zh6/CDXkznzK2m6WdK25Z4umD0rhKtit8EtqMBtCkLjuGctab5EXfUNQ
	 /p+PQs+G9jT36/mCs3BYgShj4SYs6mgwDtOuKz+PtSIJPnSQNxhZIFhxBk72goCHgcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360429;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=FU7LMdhr0LBywtcHmD3nXIB5ez8LpG+jeXplY05T87M=;
	b=m/oYxdYIgTA4kMYlsf2wLWGJH+syVIOUt+kKpzbPPGaq4bzZ47sZwz5po7fiUOBGR18B
	 rTp1cQiGaQpUG4mcvv1oozgGEEGp+gpUZMT9FT2XN5582JYfBaby+cqngJuGzqFcszmhE
	 VAUqnBrMVrGHOdUIKzjb/QjQaev1vIn3ORSqz63dJaqlkvTQPEkywWnFwAsORS6YeQor9
	 kbSddf/Pxp47SQwLdFNki2yY7miGDzi/kFwLYzPrQ4mq7ZHWNqZnaXQ+UTxHW1g8+25HT
	 D9t8NZxg2zmlutC9G4WWQ0JfK0KqWkkW9AC4bTv/SC2w2iLOnMwokooqMK2Zr1yBRbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHaXoIgF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95493606A6A2;
	Fri,  4 Dec 2026 05:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHaXoIgF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 297671F00933;
	Fri,  4 Dec 2026 05:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360429;
	bh=FU7LMdhr0LBywtcHmD3nXIB5ez8LpG+jeXplY05T87M=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kHaXoIgFKXeip5yrHvstD6XpWqxNwtvJS+ntu3H99RKypnuU16uPtf5NPQd1J6+92
	 V03Ad3W8tqK68iqzQWpVSDUd3S7cKv0+mo1NXKclWX+d5pXvRMconG3yAMEcyrf+tJ
	 kPuhXBbRacxgwzzzyc7wT6JSe861nM7ptgvzA2SAG/HIHePTAWZpzKJqYA98uUyDlJ
	 XtzDv2J5UwOio95lNI7SRtWV33wwjXCAqgV5EpFtL2g6/oHSZCLJ8BzB03jn3N1YUP
	 6B4wQjLM1kVnvV4M2vT+gmn48/5b9+6M0EKjmOkaZqnzqKI2YpfE6JRoq5hSooTxTp
	 p4kDtQydW7fiQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB8B3924A7A;
	Fri,  4 Dec 2026 05:00:29 +0000 (UTC)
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
Subject: Re: [PATCH net-next] sctp: improve memory allocation patterns
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179636042765.834438.7023894799623343687.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 05:00:27 +0000
References: 
 <610167b27c7b303afe9650a950161becf890b48f.1796103100.git.jamie.bainbridge@gmail.com>
In-Reply-To: 
 <610167b27c7b303afe9650a950161becf890b48f.1796103100.git.jamie.bainbridge@gmail.com>
To: Jamie Bainbridge <jamie.bainbridge@gmail.com>
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, kees@kernel.org, gustavoars@kernel.org,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org,
 linux-hardening@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 16:39:37 +1100 you wrote:
> Much of SCTP was written before helpers such as kmalloc_flex() for
> safely allocating structs with Flexible Array Members.
> 
> There are also some instances of allocating an object using the object's
> literal type as the size, rather than dereferencing the object type.
> 
> Use modern alloc wrappers and dereference types where appropriate.
> 
> [...]

Here is the summary with links:
  - [net-next] sctp: improve memory allocation patterns
    https://git.kernel.org/netdev/net-next/c/2bd980c0dac3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


