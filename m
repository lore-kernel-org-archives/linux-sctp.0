Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171770;
	b=sTypcDqojW2xmuU5AlTsGG/uPPa6IOM1XiupEGBaLuFb8R5doBN7hqjGgTnLFv91jUkz
	 1nhCCcBUEiAVnJgdVTGmLdDZ72dVEHTICXWRZrMDMoblcQ+/hd6fFZaPvJ8UC2n3prymw
	 fuJ/A2fWVPVn40keqN414Ehm/xW/HgReJTNihqcIiAAfVwUwZKI4XyboZsbfAXtNWA3uy
	 XIMajxiJ8D+3HNAzjIuPcEPf3yp26PHb7Zy5UwrVnr7M1RrpnpudJe/G5SYXktzpUJPFb
	 VzHdpBaf0FECkEUwPY+HnI1xoVe66tJK0EPORtWtrgcZZqmXH24GeqpuGNS2GPgCYjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171770;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=eBNJOcBzdMDxxu58aeEohDiKa3Bz8tgRUeYxHXenPiG1sAI/30MMRp+GOZImT6Dmnvmf
	 6f/qJ+ysnQ66t4rZD9LCnw6CZo9iAFZ8CkVwcUlYJN+thfgBQEaZDa67yU2KxSvzq2b76
	 mTgIXHk0C+AOEPJLyVPT5xHcsiliq5zZjqctixpFk+Y72ttyhzN+FrQivgRrLWgR+BJ7+
	 jnLadAt9Wxz79I6IYzX+1u5mkx02FaZE3NLDgG6qijE85ZrgT9dJm5O+eh2CFlO3m+F22
	 wmzy/7mVrIOiz1JzZHRNKmhxYHhJ2JkhzbR223xVq4lVZZ8NeyzZtHbk1IaT5/2tCaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNqLspDP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93987606A31D;
	Sun, 13 Dec 2026 14:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNqLspDP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696621F00936;
	Sun, 13 Dec 2026 14:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171770;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aNqLspDPP75c1HFkZYlTLQh328J0wT0sIyxs5VWRlnopyJggLRKmN3wFUBzMRWr6q
	 uxBvUehYevtLH9zbrFOSRvlQu9hVfOeP7SMliO6G41hs/XTvtw9hgS6+iReS9huZ5j
	 kM3UO3IjZJ8gGn8kVda8zwEh+8iRA7/cxGpSfAWFqUyG/iyt9oC40RvMMBNtaBHwN/
	 YDNrxJ5BpFCwaMgDD0wkpZG8OOWKYtQID3wU6fHD7zUgEcxbxeDX33RCubBKBKjiKX
	 rYxCBmAWfLt6IfGYSXs5uXjdLUNwElrzIeUSoXpYaJI32MhpqCzOePCsUAgHTpC6CP
	 RlP9DEqT3h40Q==
From: netdev-bot+sinfo@kernel.org
To: =?utf-8?q?J=C3=A9r=C3=A9my?= Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
 Xin Long <lucien.xin@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] sctp: auth: discard packet after delayed AUTH failure
Date: Sun, 13 Dec 2026 14:22:48 +0000
Message-ID: <179717176890.3294.15346488561782697472@kernel.org>
In-Reply-To: <20261213141916.3880967-2-Jeremy.Jean@oss.cyber.gouv.fr>
References: <20261213141916.3880967-2-Jeremy.Jean@oss.cyber.gouv.fr>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
