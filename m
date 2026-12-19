Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712761;
	b=P0yIQSWafJ0mcJM+IV97W1gvvkG8egENzxXZncL9rYSoP5+Bu3D2zo5R65nqL+xwWhhM
	 dlAwqgQJ2ozdszBtCPW6u4At4Ejoq+2vzwOYIAKx+yHJrC3pFYNRb1TFJpOexP1kWEzpm
	 biIGwAAy4c0z4/gLn+NSXyqHW22o+SrTmTp71+MTsS1q8m43MG+Crnnrd9h7XDI6v2ONm
	 Bla2d86xu+glHYGLjOoyU1zD+mwMRRAFiiUTppPaicFwXHb5BiMh1Q0wYH37A6CcFA1Mg
	 iP5SQI9uWH2tXSD+uusDFS30BRVHSj4EqeV+fMhUudOR2Hivv2SEr8jrS6Irr4OCLlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712761;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DSePuqfScQ1hXEg3EGpCXUU40i4OHiLH9ubZbpD9sDg=;
	b=x0ACFVzP0JuN6lKGprc1531p3k0lP2MMdyvsV3gLSpfIWuOdau7XrKyj8Gq0V57C2W4D
	 NSpxOmhyYcHR8Zi9Cgzm9dSnshOED+EaLrBZuXaUxqH52wkwkX7j2YFR++sxLiauSMgvC
	 W+CF9lhuE41QI7o1YxRzCNgZhA9fVkCo0oaCCc3YSrABOcGDeNxrVExRL2WN12J3+IqjH
	 UHTSJeoCSdajOl+RhY/iQ3RXVwx5/Smh/AHE/GahsMJPjWaA5YlwfvYSsd7YN5psOyx4k
	 U/eeMym3kV8XJ2NYwzbn8LMll9CiRR6tntAPVbYP3pMJFkP65ZPvH6i7ogU+qNuL/tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7zL9dVi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937D3606A32F;
	Sat, 19 Dec 2026 20:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7zL9dVi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 138F41F000DA;
	Sat, 19 Dec 2026 20:39:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712761;
	bh=DSePuqfScQ1hXEg3EGpCXUU40i4OHiLH9ubZbpD9sDg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=J7zL9dViFkA7EkXDvxNntn/mUpzHUIptEmYwd0nZ4i0/6g6ieU23bzdBk8LBOaRqO
	 P2BobDQxNHC1Z2zdE2gqff4KU5itLXRu2J20zZxLCeSjmM1/bk7T9N1/oMHhA+5W8l
	 7zSO7l3D2iZfL8+/CaGDRBzQzrSkdnUsbbpXBJsj58hECIq07QbnoLdd5jSvE/YG5i
	 z68XgeCw9AKdJsfwWmTovQ3T/QZJuJBlhyv/DE8wBfN0eRLLtJxeRsVTq20YKKrM7R
	 G5tTgNv5ZnYUgNU9Br7r5jBXSMsNATUiX+d0YivUmCSaIRu/rdiVhVh86fwZOqrkMg
	 bUd5FZ53DB0IQ==
Date: Sat, 19 Dec 2026 12:39:20 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Austin Schuh <austin.linux@gmail.com>
Cc: Xin Long <lucien.xin@gmail.com>, Marcelo Ricardo Leitner
 <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon
 Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, Shuah
 Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/9] sctp: fix abandoned messages, late fragments
 and partial delivery
Message-ID: <20261219123920.03e7d343@kernel.org>
In-Reply-To: <20261213211121.1036527-1-austin.linux@gmail.com>
References: <20261213211121.1036527-1-austin.linux@gmail.com>
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 13:11:12 -0800 Austin Schuh wrote:
> This series fixes six problems in the SCTP data path, found while working
> on our userspace SCTP message bridge application, which uses PR-SCTP,
> and adds selftests that reproduce each of them on an unmodified kernel.

I'm going to assume without looking that at least one of the sashiko
complaints is valid here since this is a v1
-- 
pw-bot: cr
