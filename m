Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768924;
	b=m8bEPLs7NRVwM35LjGaOPMlvO8IdUNr2/NKkGxXJXN9h5m6lIMo2MGqozmXv7RVhYBts
	 tlL/1rMUR+xbsVu1gvq54AWdf2el1B9BpuWcD7oQnsXoPszd0ZNqc2jbOziKcIY0Y8TIY
	 MSfIWI+y4A2Etbqd6/cQIW0XNOSW64wAXV3yeWKOEPgrWISXsVCKS7wdS/WByfWi/A8DE
	 uULvlQhGPdqnFbwcOx7ZCYq8iYl/GXWfdIPBF+g39cP1tb/dMXfbGdfyzO0morAdWsJXP
	 Yon3LfeNB/Bz1n+vUy6WBdXMavNYh9hadKQZ4rCk571yc7YYTUULd9v52l8miW5P/VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768924;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=lwSpjFNeBOnTagXB9F4rWv02lHbY+7YOOIJ40nWyPEQ=;
	b=dvF2TZjLkTdqJ0Mfz5y1YCNXg8QqRdz+AxH4kt9arPTI9FojW987kWUVxpQxngBf/bEw
	 VaBzM/d03cIt7IHT8UZmzs84HKR3J3thVUrIP8vYQGY0ruKG0J38qy3HLPYn3u83d1gK1
	 OAGTMUNZYZQWRLZfBE8FHy0mBZgNX3E/U4Q2cJII2d5Putclf7eyI7TuIEU/K0W3BN/Gy
	 yZ9Ep5DcbUMjV29Wxy85ADTcqSBi8cNaKZGOpBelO+p1pB7gpMK1sEZnmEomy2Xz8AK0b
	 3dUEfgvqzvIwzXkEKT9ks3SY4uauD9GLFLEVAPo/OEU7HZ/su/7vArHr65sM7fbEMJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=IWUXgUc8;
	arc=none smtp.remote-ip=136.175.108.21
Received: from mail-108-mta21.mxroute.com (mail-108-mta21.mxroute.com [136.175.108.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5C0606A683
	for <linux-sctp@vger.kernel.org>; Fri,  1 Jan 2027 02:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD5C0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=IWUXgUc8
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta21.mxroute.com (ZoneMTA) with ESMTPSA id 1a2cefb6b15000b42b.00b
 for <linux-sctp@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 01 Jan 2027 02:01:53 +0000
X-Zone-Loop: e3c296c6ba77cbc379a6805492c88b2b616a0f8330cd
Received: by filter007.mxroute.com (Postfix) id 4k0n9r03R3zWZgm;
	Fri, 01 Jan 2027 02:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=lwSpjFNeBOnTagXB9F4rWv02lHbY+7YOOIJ40nWyPEQ=; b=IWUXgU
	c8z7jt0tofAivjuouwvMr9D332Bqb8jByWJhVN4l942pkW4PVNp9igHvblDyAJORQk8SnO4x215yn
	XHwfvIXBDxEWkiGKjJL2yitKdstZEHhHqZAw7igPIatZ2s94MKZ4JwtnVPib32mn8m7EKMHKDn5R9
	LyivLqchaD1Z8GB8idd5ZFm5f8l70hColrtIIwqJgy5H8RQQBqjb+0wbEQlEZhSfjN5+5TZuuHIPA
	pGUbucEJA4Ozym2oIRZSCqD5+6j8CyHD7Xfff5amvxM0V+kbJH9Zgj681SvQmdy7UO5O2tqsEdc7N
	CbXX5PSbJ04wGdFfe3EISS5LX0Pg==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xjRxm-0000000H7QV-2lCh;
	Fri, 01 Jan 2027 03:01:50 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Austin Schuh <austin.linux@gmail.com>
Subject: Re: [PATCH net 2/3] sctp: do not queue a partial delivery event on a closed socket
Date: Fri,  1 Jan 2027 03:01:40 +0100
Message-ID: <20270101020141.2599550-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179871235435.2435140.11259258322690007043@kernel.org>
References: <20261228221204.3204097-1-valentin@devling.xyz> <20261228221204.3204097-3-valentin@devling.xyz> <179871235435.2435140.11259258322690007043@kernel.org>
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
X-Authenticated-Id: valentin@devling.xyz

On Thu, 31 Dec 2026 10:19:14 +0000, netdev-bot+sashiko@kernel.org wrote:
> Could the changelog mention that sockets which are shut down but still open
> are affected too?

Hi all,

Yes, good point! We skip the abort notification when both shutdown
bits are set, including after SHUT_RDWR with the descriptor open. A
half-close alone doesn't suppress it. We still end partial delivery.

I've updated the changelog and the sctp_ulpq_abort_pd() comment.
The pdapi_flags comment is stale too. More on that under 3/3.

Valentin
