Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176409;
	b=fSGrEc79W5NPoHIsyWY4d3PGiTntSvHCyewtuH81Eg1FMd+BEY5ZeJACpwjnvw/xIoIj
	 7kAyz086YRxlXy6QpE4l28lupuEspAAoMfzi6tbaMEQs5fnQ3KIpcrN7nBnzo0euXExAH
	 EIEzlKxscVAc9GIXLXBi0zCuCzEEOvu+ZvGxUsuNd27ONG+nf+sUaGc/WV5KM6cqbyP9l
	 y8VkFob/wNIOzdt5BLtlTbzwlFnK/5QRwKiTDOV2S3ZAusMR1ZJU9WrWx8C3eyccki/F3
	 HAf2sakznQcs7NRAEySB9jKGtZ49P9pNuJB/i9Phpn/s1CRq7Hzu8PcXNYB7aCa53WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=AahP41vDqNRIhWj6qh4gAySOP1Q8l92QFg/HcGCApo8=;
	b=o/Sm42M+jtq72490MRQwbdIYyL019a3k/8BkAxFKGnb/rPqcSILK48GkgZ8b8BJfGUT1
	 GMG4UM54hYl/PC0L1pAaL/Mm7jSeIfj3SFk6OYOssY54Vwm6qIMZ9W6/FibtOeCDA40sQ
	 TBY51RJi5pa8bVM1/LYUHT85SkqIa1Ex12kvwPySuZ27ixgOFG//fIN5XOuIDIjIgPzs0
	 apS421oDOR9XTqBFXBlX/0i6WcUYU3K1J1OyFER3wp7n/I3+PpQyZDlTv8qoxo1ikFGBF
	 5SSLt4FAFUwTVSEMEZ3113iVmXiei8WfCyid+F2Vd9bB8byzv6Iz6oHVNiAVR0petfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ml6dlTpn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E99606A32D;
	Sun, 13 Dec 2026 15:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ml6dlTpn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE58F1F00936;
	Sun, 13 Dec 2026 15:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797176408;
	bh=AahP41vDqNRIhWj6qh4gAySOP1Q8l92QFg/HcGCApo8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ml6dlTpn5FYYXTGwrcZEkamcf05rKMGSo6N/kmCjx/kKqjbJUbhn4ytC5XAabAVnm
	 n2Ist76dscjgRlrEeAc2bhMo4av6Rd6h1lSc/hm1a9FGfLKrHaLlT6l83jv4ie2ok7
	 9RSbYKX5tJQ5IfLSWjdJXvCJmw4A1y9tGbddxwAUw30CK3E8vhwMN5mvz83SG/+M7A
	 mniUuZLvoMfTAtI+tyZearBl5cBS57TGUrIekI/kzi4tslmeFzrCIX3WQeypouzwRt
	 4ONycZP2buS5gILsTOSmwVpSZEZqS0V0FU+szhM4qFFWyR3FdxyAjnNtU+lSsFVo2H
	 pBLVcax1FZHbw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C193808236;
	Sun, 13 Dec 2026 15:40:08 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/3] net: gso: segment length of encapsulated GSO
 packets
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179717640739.1865446.13618004974078406948.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 15:40:07 +0000
References: <cover.1796548830.git.julius@bairaktaris.de>
In-Reply-To: <cover.1796548830.git.julius@bairaktaris.de>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, sdf.kernel@gmail.com,
 willemb@google.com, willemdebruijn.kernel@gmail.com, ncardwell@google.com,
 kuniyu@google.com, alice.kernel@fastmail.im, wang.zhan@smartx.com,
 marcelo.leitner@gmail.com, lucien.xin@gmail.com, linux-sctp@vger.kernel.org,
 dsahern@kernel.org, dahern@nvidia.com, steffen.klassert@secunet.com,
 nbd@nbd.name

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sun,  6 Dec 2026 10:23:24 +0100 you wrote:
> skb_gso_transport_seglen() returns the length of one segment of a GSO
> packet, which the MTU checks of IPv4 and IPv6 forwarding and output
> compare with the MTU. For an encapsulated packet it counts from the
> inner transport header and adds the inner L4 header: fraglist GRO
> leaves the inner transport header unset for the inner flow of a tunnel,
> and the inner UDP and SCTP headers are not counted.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/3] net: gro: set the inner transport header of encapsulated fraglist packets
    https://git.kernel.org/netdev/net/c/3acf14a8d26d
  - [net,v2,2/3] net: gso: count the inner UDP header of encapsulated UDP GSO packets
    https://git.kernel.org/netdev/net/c/ebffc248aff5
  - [net,v2,3/3] net: gso: count the SCTP header of encapsulated SCTP GSO packets
    https://git.kernel.org/netdev/net/c/e5058a30a246

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


