Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819596;
	b=ktmxE6cN1oCnZjRKS25VpvIc0B5c7dkJL0LUPTbXBWeE9g4UXy3yUUkhHtCVHJQ4IZlx
	 QuOK4VNqXVcJcIZrOIfR09xM/Yy3x25ChS+aNWaeWyBsGunYPeTUfJ6/Ew7WOujQHAs8I
	 9vC2CiAoAY5l71D4V0JFGll2fkgVViACJeVFYCPagGuRdDK18U+z9EFNCL0e2TItmf+mn
	 B5gpL4uAPSiXW119kRlixZs4WBFvWLJWRfJgy8v0LauvGnIIwIKMes51PhcrsYPwlXk/U
	 gSUYAsMpBBgs8omO/GtUDFAHEO5SGg3R4szBD7RUAByKSbKR9qhRRGiJU2SzOhPpRvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=0/Sed6c0TKAMP32N2c5iS0/+C/l9MhFHbbGkLbi6QVG0lruSsMyBwV86I+sm0c/FGlFJ
	 rmks2KMZbFYn8WuHpojUWbZSoIXklXWze2usY3AYw/LrN3LFAEt2DU1fRt/J4raBvX9uZ
	 au0hT7kQw/FYxKN15Wp23v1F/JQ11mCb5HGoYddeNn22Rj7RiGyN4ovduCxTgGVXVwuEN
	 0/CThVvSeKu20pGkfV+TZfY/PDIaQMV3jelVskgfshS3dC3x7lz2D3r3HpGIi+louRBDW
	 kFZm5MXLFLM/D9idT8GxgC0CUD0yudqpX/3TFj/dtqEnvePbMRp0RhrCDjHmSQG/Xaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TD5+I8xK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D88606A32D;
	Wed,  9 Dec 2026 12:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TD5+I8xK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 379981F00A06;
	Wed,  9 Dec 2026 12:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819595;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TD5+I8xKUwbw0n1CAQtkhSiYyEkYfsMQct1dTtR6uFXtW5803t+Skb6CcFiDcOj7X
	 Bz1rXSsmhw+dvwtnzBifCD7k5iR4DQR/17+T/T9o7sGalVatx9o9+ufntcDF7YpM9N
	 IafTM48l6FTJqxf2xHaDAVvSN5exw67skiZ6mdwB4f/Bw6Jx1zwaXORgzf0KqgTcTU
	 qqzovhzKuQANMdgBkLastYhs6+dZ8W6nG+B2it53L/9Wt+wOgS7tMXhW9/INbT2o2/
	 cx0UIQKKAtzxdBuAhrsqnmhRST4qvT1NEBVQsiXzS2rEp5Hf0GS/6k+Kq3FKXhw1sK
	 k9o88/4HZKDvw==
From: netdev-bot+sinfo@kernel.org
To: Shawn Shao <shawnq1@163.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
 Xin Long <lucien.xin@gmail.com>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v2] sctp: validate SACK gap-ack block ranges
Date: Wed, 09 Dec 2026 12:33:14 +0000
Message-ID: <179681959471.3307.2342361820259880074@kernel.org>
In-Reply-To: <20261209122748.3833098-1-shawnq1@163.com>
References:
 <179613469562.187341.14965162957276514602.1796134695.3-1-shawnq1@163.com>
 <179635072618.3146.12542354371056584235@kernel.org>
 <willemb.269cbda263ff@google.com> <20261209122748.3833098-1-shawnq1@163.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
