Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445711;
	b=4N5YBWbHARPdDX1FR+uIgadnStM9Ut5+79s4oh7GiJJC8+vR6nar79SAMfqkHVJvFlv+
	 biyGXO5pp8TkXpTVluyviWX5CdzVTWcdAxAwuVcXOru0acKH2+UuQ9EImLpjPFFd67nta
	 HiAG8QWnltCPcNKWIPJVlL5r6/MNQk3XCc+17VP9MRFiO9phkTpQ+/tCG+iCB+voNW5NP
	 hJTtBhA1jWZ6yT0SZFxrZEBpRDB/tEygKfUFaF04lmEH6gPS8+DURyuFwerCDtwLKQXWW
	 siviDZvmUzoNyciMWK+zaUySlRJqvYJ15CNFhNvH7t7MaIqopCK94cf7XAzQ2wq2EZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BKZZD+LAWSwaqqNrtzkl+n6VCxN3m0YPrBwJpOYx8Bg=;
	b=XbGKIYU4ME+C1UwSOO+L9CXY/PZxXx72ulzOc4i8MAPJvP65MUgIr+HCd4rHzO+HFhSx
	 ZRR7z/lIv4FrfnDGdI8cp92+PHZ5RVHJLxBTQgdiHBsIzd1xirJZgGBfMyCVQ15cEei6g
	 NuLsJ50tQjvYZPyZZ5PprDykvmlkkUB6vLHfUlQki+PGtyXWCrPU39n9epLfJ8bZeiRlN
	 2XOBC3OG6/KkS7n76aee3hns2t2eIo7uMKB9mVhhi33b86NPrGZxb9jQVbOhHs/s72JrD
	 AIUWxT9jPHO+IeRaiapMdVcbnxb2NmCnxi63kkdfZBYmsn5WafdG1Mraaw6q5btfA3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=pGc1r4jW;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97046606A321
	for <linux-sctp@vger.kernel.org>; Wed, 16 Dec 2026 18:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97046606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=pGc1r4jW
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so215138a91.0
        for <linux-sctp@vger.kernel.org>; Wed, 16 Dec 2026 10:28:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797445710; x=1798050510; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BKZZD+LAWSwaqqNrtzkl+n6VCxN3m0YPrBwJpOYx8Bg=;
        b=pGc1r4jWbYOnVZhHcSoRlPzze1PMJyLkyoQY10k9lzWMRtU1WoXWRoDnp2wO/vWtHo
         0Xo+QxTs2yyBZXx4LK4I2DNQ8fasX4t48duK2AGzO2L2igAi5pPhErreiUAsPmWwYm1T
         lwAnwqSB6YEbp7+t270Si4qouBOyIsRIB8KOIsWerHWccZdcCCFI+0DkPx6UF522LitS
         y9x+afMQPgBVVh9CoAtNTeY/y2aqwzi4Ssyq97uWVZ1oITrealGqDcg9fF9/PPQL8OS2
         3ojKCm6a/Is7VMI8BQ1r54C3DHB9jO78EQczIRCZ3pkEbGr4n/WtvmlMC8cDA3BECy3x
         5+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445710; x=1798050510;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BKZZD+LAWSwaqqNrtzkl+n6VCxN3m0YPrBwJpOYx8Bg=;
        b=jdchKbPcXUOaojfnbnS4FORGOtXSWWualvny65hw2K6qjfJWYRlwO09fpoDi1PwIw9
         77aLVA/dpprF6JGGNisxgX0OuU+LzDoZWna3U+tCqkKyjB9JY5sdXbCnLS2tSPcP48MA
         1kzMmZ9x5Ofti4dPn9+uYlDDHCnejl36DADaYz0drUOXcKt0633R3UGg4AoUcV9Y56hF
         mtKiCOlfYezDde2vq2aQC02YmQTAmQPTWciMqg9NB6tSElLRVir2Ey7pM2N9AdUwSDPQ
         2KSeJJ+OmxthDR6HEZfaCYGZix7FdZJ77kQ+gx29RX2yFvQ+rRPqZZXeYUPmDAncja/m
         EqiA==
X-Forwarded-Encrypted: i=1; AL+hErF/8880wUOOE+cA2doIOMAuUzaRxqYuZU/FCuxhe1yqQXCvJomy7nHXT5VI+393KISPqo0U3PMun/bU@vger.kernel.org
X-Gm-Message-State: AB4q+uHgUM1F5VdNmB2TapIwF9qxO+DSvzusGmzx8zHbskj1dHTvJqOZ
	TG7k/DASA8yVas995YwqpH3ifDUoolOK/cqi21gv6Gdr2dvw/QPLOOZi/5Gg3hGZv2ne
X-Gm-Gg: AZFdTZdc+uuRtb56xgYH8bk99jeyQhiR+H7wje/kM3u6N+OLqYCZYGVLLiE5QFVfIV1
	JhuFN5KT/ra9qKNL8OMRAMrptDlywU0TFmCE9yyzy0XwXOft+l0zGClFYCbI34ech/gpDuM1dZu
	GVg1+dEh9qtjG+fWJgVjkcuAqMFu4SLII+n3cy1f8SszGSLelCJwxfIT8KYY5Q6/yGQE/ir+M3L
	iwPNwPxI8mK5omOmKgf2ImO+JkRmd8VXlCIlzJnnL5kMOd48iJ7L9pB8KKE1zDfVYsJvMxKRCcK
	6zs+sb+aGaEEi3Cvz6vs88AQWpuNBc2Pak40VsZJm6SDwhBTH5MqnmMYf9EBn5E6tIdZ9xLJOit
	uarDtzepsFxxCvyRaiiPqtvdt0ytGpg1dL2clyc5aSbseT8F8cbzs/AMUW+3AO6riK0Hz9735J2
	KBZZlj/porF9SWu2hQeOsnu5/3tv1MKXeoJh7hoMqvJpdpgjZUAsC9i2MtuB75I3DSSJLshtlq0
	o1QC+NUHnMonvZtGLLN/onp8oWvHcYJcSJOERuyS5VW5XprkGm8i2szEg3Vcefzoi5+/ncqLmLF
	otOql9xCaHGiVeCLWbAlGHorS6pePpkphitgw/mReTvZEq0FXsayurV0yIs9FpT3Xhr3hlxgDPm
	mF2ZW5vc+By/DQUvPQQqKJlg9cGFjRj/R3v6/bj4ekwdxtpcrR79o4ZwTqPWqE0FIiOCymUrAcY
	X59VmrAAN68yTIhfqDLFxgtley5ztMjoTY
X-Received: by 2002:a17:90b:3f47:b0:3b7:e55b:c580 with SMTP id 98e67ed59e1d1-3b95e3edeecmr680273a91.34.1797445709833;
        Wed, 16 Dec 2026 10:28:29 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm12081318a91.9.2026.12.16.10.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:28:29 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: netdev-bot+sashiko@kernel.org
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org
Subject: Re: [PATCH net v2] sctp: preserve active associations on send errors
Date: Thu, 17 Dec 2026 03:25:23 +0900
Message-ID: <179744552391.465552.11543083401184922692@ikotaslabs.com>
In-Reply-To: <179744091517.3136.928088335280394872@kernel.org>
References: <20261215163547.1009512-1-ryosuke@ikotaslabs.com>
 <179744091517.3136.928088335280394872@kernel.org>
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

> Can this free an association that is already linked on ep->asocs, and
> underflow sk->sk_ack_backlog?

Yes. With interleaving enabled on a one-to-one socket, I called
listen() while the send was waiting for the handshake and let T1-init
expire. On v2 the next incoming connection was refused in all three
runs. In a separate build with tracing, the association was linked
but back in CLOSED. I saw sk_ack_backlog go from 0 to 4294967295
when v2 freed it.

> Can this leak the new association when sctp_primitive_ASSOCIATE() fails
> with -ENOMEM?

Yes. I bound 8200 IPv4 loopback addresses to make the INIT too large.
sendto() returned ENOMEM. On v2 the association was still reachable
and rebinding the port after close failed with EADDRINUSE. The trace
showed COOKIE_WAIT even though the association was never linked.

In my local v3 I replaced the CLOSED check with
list_empty(&asoc->asocs), keeping the socket ownership and dead
checks. Both the incoming connection and the rebind succeeded in
all three runs each, as on the unpatched kernel.

> Does this still free a CLOSED association that another sender on the
> same socket is waiting on?

Yes. If both sends wait for buffer space before registration, the
second can still get ESRCH when the first is interrupted.

> git am drops those notes. Could this limitation be stated in the commit
> message itself?

I've moved that limitation into the commit message.

> With this change, the free also requires !asoc->base.dead and
> sctp_state(asoc, CLOSED). Should the comment be updated to match?

I've updated the comment to explain that another sender can add the
association to the endpoint while the socket lock is dropped.

Thanks,
Ryosuke

pw-bot: cr
