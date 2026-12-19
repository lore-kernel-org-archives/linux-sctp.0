Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655727;
	b=ZQe73VjpvSn2wT8Us8XwxJ2VF1Rrz+b9OsZfPXs/nRxmQ4/HVebriV8xL5TSmWJpFchq
	 4DeBevZI1O17XhMvy4+vBZyk0Zh9QlMwV1eSGffQLUklAs/lcFdxpi7Uu0RFGq1Dojk56
	 e+zw8v0FPM3aYD5KVMTfQUtfguX7ammPBDkdJE9XSOiti4xs4UPMIed0iIxJHhE/bAmk/
	 KvWdgzr1sQUuvK/wu8cp9k77hP4xAkKabPIK2DL8T+6OeNsoGfQyPuyAJsQx0Rs2seI6E
	 TVUIjq2CjAHtEN7JKfjYw5K2XcPiyxox1hS6hYBPtQzEQdmWU4SmBVbAPsblF5BZY5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655727;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=peMX/BbQBLXPtZwjl9x3eyc7dKcoK5iNuroD5xIBbsvax7yfzJTzy3J75RxdfYOA1Di+
	 FfDhPML+/DxxeJOFNGBHtk6a4caqNjSjB2g6DCaeitoVvyMHrnCwF3QxfhTCXadZ0qKIg
	 6LexD5VBIoHvo4f8uV9Sl2bEv/w34h/I496/ni28PR0IneDTaQbpa2aiSt4duKj5WufXN
	 fkhPQCdUYvsHwzPSXRmlJk0oj45r/lqCZrZMEu2/7Bb29eyxu13viA+rEIurfynMuZVcy
	 Lk0kz4xMmjsCSwXnHyTM4gWyMbObwqhtzcPZ7m4TqUOv+5kwY8f65bJR4mS4/4GwHfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaQcOlRF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD1F606A332;
	Sat, 19 Dec 2026 04:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaQcOlRF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565B61F000D9;
	Sat, 19 Dec 2026 04:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797655727;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eaQcOlRFSl1aj3XGQxG86Qh5mBgvMViC5cLRx28cPmXuEPpidcbU6CnfEvcTYI4RD
	 R80we5VwadTcy38kK6WU9Otvwexp4bDhsfOUbXtihZEGvkQ7sO3rYcNECCnsLMnh8r
	 IRtSxElbzkIjFtAdai4ldqb15tTzgDd8MPmgZORhDZbniupohe/cU6aAg+ihtUIXAh
	 eVbWdJT2gzqsK6xiGscyofN22TPbo+gzxyTRT4h6mT4lMh5UmNOKixkbhjKWNVA9kq
	 kGuBhPznxhbeRpTcLVJK0STN2Pvgte3CfSZb0I7IUYoRrdxBcG58E3GFDUcpFOfJVP
	 wh93DevcujxnQ==
From: netdev-bot+sinfo@kernel.org
To: l1za0.sec@gmail.com
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>,
 stable@vger.kernel.org
Subject: Re: [PATCH] sctp: include the last complete chunk header in OOTB scan
Date: Sat, 19 Dec 2026 04:48:45 +0000
Message-ID: <179765572588.382735.10520326073756202851@kernel.org>
In-Reply-To: <20261219044738.3926117-1-l1za0.sec@gmail.com>
References: <20261219044738.3926117-1-l1za0.sec@gmail.com>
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
